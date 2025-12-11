<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Place Order</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <style>body { font-family: 'Inter', sans-serif; }</style>
</head>
<body class="bg-gray-100">

  <main class="max-w-3xl mx-auto p-8 bg-white mt-10 rounded-lg shadow">
    <h1 class="text-2xl font-bold mb-4">Checkout</h1>

    <!-- Session Messages -->
    @if(session('error'))
      <div class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4 mb-4 rounded-md">{{ session('error') }}</div>
    @endif

    <form action="{{ route('orders.store') }}" method="POST" enctype="multipart/form-data">
      @csrf

      <!-- Cart Items -->
      <div class="mb-4">
        <h2 class="font-semibold text-lg mb-2">Cart Items</h2>
        <ul class="space-y-2">
          @foreach($cartItems as $item)
            <li class="flex justify-between border p-2 rounded">
              <span>{{ $item->phone->name }} x {{ $item->quantity }}</span>
              <span>{{ number_format($item->phone->price * $item->quantity) }} MMK</span>
            </li>
          @endforeach
        </ul>
        <p class="mt-2 font-semibold">Total: {{ number_format($total) }} MMK</p>
      </div>

      <!-- Payment Method -->
      <div class="mb-4">
        <label class="block font-semibold mb-2">Payment Method</label>
        <select id="payment-method" name="payment_method" required class="border rounded w-full p-2">
          <option value="">Select Payment Method</option>
          <option value="kpay">KPay</option>
          <option value="wavepay">WavePay</option>
        </select>
      </div>

      <!-- Dynamic QR + Phone -->
      <div id="payment-info" class="hidden mb-4 p-4 border rounded bg-gray-50">
        <p id="payment-phone" class="font-semibold mb-2"></p>
        <p id="payment-name" class="font-semibold mb-2"></p>
        <img id="payment-qr" src="" alt="QR Code" class="w-40 h-40 object-contain rounded shadow">
      </div>

      <!-- Receipt Upload -->
      <div class="mb-4">
        <label class="block font-semibold mb-2">Upload Payment Receipt</label>
        <input type="file" name="receipt" accept="image/*" required class="border p-2 rounded w-full">
      </div>

      <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 transition">Place Order</button>
    </form>
  </main>

  <script>
    const paymentMethod = document.getElementById('payment-method');
    const paymentInfo = document.getElementById('payment-info');
    const paymentPhone = document.getElementById('payment-phone');
    const paymentName = document.getElementById('payment-name');

    const paymentQr = document.getElementById('payment-qr');

    const paymentData = {
      kpay: {
        phone: "09-956486432 (KPay)",
        qr: "/storage/thumbnails/kpay.jpg",
         name: "Shine Si Lwin"
      },
      wavepay: {
        phone: "09-650004732 (WavePay)",
        qr: "/storage/thumbnails/wave.jpg",
        name: "Shine Si Lwin"
      }
    };

    paymentMethod.addEventListener('change', function() {
      const method = this.value;
      if (paymentData[method]) {
        paymentPhone.textContent = "Phone: " + paymentData[method].phone;
        paymentQr.src = paymentData[method].qr;
        paymentName.textContent = "Name: " + paymentData[method].name
        paymentInfo.classList.remove('hidden');
      } else {
        paymentInfo.classList.add('hidden');
      }
    });
  </script>

</body>
</html>
