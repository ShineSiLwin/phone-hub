<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin - Manage Orders</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>
    body { font-family: 'Inter', sans-serif; }

    /* Modal styling */
    .modal {
      display: none;
      position: fixed;
      z-index: 50;
      left: 0;
      top: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0,0,0,0.5);
      justify-content: center;
      align-items: center;
    }
    .modal-content {
      background-color: #fff;
      padding: 1rem;
      border-radius: 0.5rem;
      max-width: 600px;
      width: 90%;
      position: relative;
    }
  </style>
</head>
<body class="bg-gray-100">

<main class="max-w-7xl mx-auto p-8">
  <!-- Header -->
  <div class="mb-6 flex items-center justify-between">
    <div class="flex items-center gap-3">
      <div class="w-10 h-10 bg-black rounded-xl flex items-center justify-center text-white font-bold">PH</div>
      <div>
        <h1 class="text-3xl font-bold text-gray-800">Order Management</h1>
        <p class="text-gray-600">View and manage customer orders.</p>
      </div>
    </div>
    <a href="/dashboard" class="inline-flex items-center px-4 py-2 bg-slate-900 text-white rounded-lg hover:bg-slate-800 transition">⬅ Go Back</a>
  </div>

  <!-- Session Messages -->
  @if (session('success'))
    <div class="bg-green-100 border-l-4 border-green-500 text-green-700 p-4 mb-4 rounded-md">{{ session('success') }}</div>
  @endif
  @if (session('error'))
    <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-4 rounded-md">{{ session('error') }}</div>
  @endif

  <!-- Orders Table -->
  <div class="bg-white shadow-md rounded-lg overflow-hidden">
    <div class="overflow-x-auto">
      <table class="min-w-full leading-normal">
        <thead>
          <tr class="bg-gray-50 border-b-2 border-gray-200">
            <th class="px-5 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Order ID</th>
            <th class="px-5 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Customer</th>
            <th class="px-5 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Phone</th>
            <th class="px-5 py-3 text-left text-xs font-semibold text-gray-600 uppercase tracking-wider">Date</th>
            <th class="px-5 py-3 text-center text-xs font-semibold text-gray-600 uppercase tracking-wider">Status</th>
            <th class="px-5 py-3 text-center text-xs font-semibold text-gray-600 uppercase tracking-wider">Receipt</th>
            <th class="px-5 py-3 text-center text-xs font-semibold text-gray-600 uppercase tracking-wider">Actions</th>
          </tr>
        </thead>
        <tbody>
          @forelse ($orders as $order)
          <tr class="hover:bg-gray-50">
            <td class="px-5 py-4 border-b border-gray-200 text-sm">#{{ $order->id }}</td>
            <td class="px-5 py-4 border-b border-gray-200 text-sm">{{ $order->user->name ?? 'Guest' }}</td>
            <td class="px-5 py-4 border-b border-gray-200 text-sm">{{ $order->phone->name ?? 'N/A' }}</td>
            <td class="px-5 py-4 border-b border-gray-200 text-sm">{{ $order->created_at->format('M d, Y') }}</td>
            <td class="px-5 py-4 border-b border-gray-200 text-sm text-center">
              <span class="px-3 py-1 rounded-full font-semibold text-xs
                @if($order->status == 'pending') bg-yellow-200 text-yellow-900
                @elseif($order->status == 'confirmed') bg-green-200 text-green-900
                @else bg-red-200 text-red-900 @endif">
                {{ ucfirst($order->status) }}
              </span>
            </td>
            <!-- Receipt column -->
            <td class="px-5 py-4 border-b border-gray-200 text-center">
              @if($order->receipt)
                <button onclick="openModal('{{ asset('storage/' . $order->receipt) }}')" class="bg-blue-500 hover:bg-blue-600 text-white px-2 py-1 rounded text-xs">View</button>
              @else
                <span class="text-gray-400 text-xs">N/A</span>
              @endif
            </td>
            <td class="px-5 py-4 border-b border-gray-200 text-sm text-center">
              @if ($order->status == 'pending')
                <div class="flex justify-center space-x-2">
                  <form action="{{ route('admin.orders.updateStatus', $order) }}" method="POST" onsubmit="return confirm('Confirm this order?');">
                    @csrf @method('PATCH')
                    <input type="hidden" name="status" value="confirmed">
                    <button type="submit" class="bg-green-500 hover:bg-green-600 text-white font-bold py-1 px-3 rounded-full text-xs">Confirm</button>
                  </form>
                  <form action="{{ route('admin.orders.updateStatus', $order) }}" method="POST" onsubmit="return confirm('Cancel this order?');">
                    @csrf @method('PATCH')
                    <input type="hidden" name="status" value="cancelled">
                    <button type="submit" class="bg-red-500 hover:bg-red-600 text-white font-bold py-1 px-3 rounded-full text-xs">Cancel</button>
                  </form>
                </div>
              @else
                <span class="text-gray-500 text-xs italic">Processed</span>
              @endif
            </td>
          </tr>
          @empty
          <tr>
            <td colspan="7" class="text-center py-10 text-gray-500">No orders found.</td>
          </tr>
          @endforelse
        </tbody>
      </table>
    </div>

    <!-- Pagination -->
    <div class="px-5 py-4 bg-white border-t flex flex-col sm:flex-row items-center sm:justify-between">
      {{ $orders->links() }}
    </div>
  </div>
</main>

<!-- Receipt Modal -->
<div id="receiptModal" class="modal">
  <div class="modal-content">
    <button onclick="closeModal()" class="absolute top-2 right-2 text-gray-600 font-bold">✖</button>
    <img id="modalImage" src="" alt="Receipt Image" class="w-full h-500 rounded">
  </div>
</div>

<script>
  function openModal(url) {
    const modal = document.getElementById('receiptModal');
    const img = document.getElementById('modalImage');
    img.src = url;
    modal.style.display = 'flex';
  }

  function closeModal() {
    document.getElementById('receiptModal').style.display = 'none';
  }

  // Close modal when clicking outside content
  document.getElementById('receiptModal').addEventListener('click', function(e){
    if(e.target === this) closeModal();
  });
</script>

</body>
</html>
