<x-layout>
<x-navbar />

<main class="pt-[150px] w-full h-full bg-white/70 rounded-none shadow-2xl flex flex-col items-center justify-start overflow-y-auto fade-in">
    <div class="p-8 space-y-6 relative w-full max-w-6xl">

        <!-- Profile Avatar -->
        <div class="absolute -top-16 left-[50%] ml-[60px] -translate-x-1/2">
            <img
                id="avatarPreview"
                src="{{ $user->avatar ?? 'https://api.dicebear.com/7.x/adventurer/svg?seed=default' }}"
                alt="Avatar"
                class="w-32 h-32 rounded-full ring-4 ring-white shadow-lg bg-white"
            />
        </div>

        <!-- User Info -->
        <div class="pt-20 text-center">
            <h1 class="text-4xl font-extrabold text-[#1f2937]">{{ $user->name }}</h1>
        </div>

        <!-- Avatar Chooser -->
        <div>
            <label class="block text-base font-semibold text-slate-700 mb-4 text-center">Choose Avatar</label>
            <div class="flex gap-6 justify-center flex-wrap" id="avatarOptions">
                @php
                    $avatars = [
                        'https://api.dicebear.com/7.x/adventurer/svg?seed=cat',
                        'https://api.dicebear.com/7.x/adventurer/svg?seed=dog',
                        'https://api.dicebear.com/7.x/adventurer/svg?seed=robot',
                        'https://api.dicebear.com/7.x/adventurer/svg?seed=alien',
                    ];
                @endphp

                @foreach($avatars as $avatar)
                    <img
                        src="{{ $avatar }}"
                        data-avatar="{{ $avatar }}"
                        onclick="selectAvatar(this)"
                        class="w-20 h-20 rounded-full cursor-pointer hover:scale-110 transition-transform shadow-md border-4 border-transparent"
                    />
                @endforeach
            </div>
        </div>

        <!-- User Information -->
        <form action="{{ route('profile.update') }}" method="POST" class="space-y-6 mt-8">
            @csrf
            @method('PUT')

            <!-- Hidden field for avatar -->
            <input type="hidden" name="avatar" id="avatarInput" value="{{ $user->avatar }}">

            <div>
                <label class="block text-base font-medium text-[#1f2937]">Username</label>
                <input
                    type="text"
                    name="username"
                    value="{{ $user->username }}"
                    class="mt-2 w-full rounded-2xl border-2 border-[#1f2937] px-5 py-4 text-base shadow
                           focus:border-pink-400 focus:ring-pink-400 bg-pink-50"
                />
            </div>

            <div>
                <label class="block text-base font-medium text-[#1f2937]">Email</label>
                <input
                    type="email"
                    name="email"
                    value="{{ $user->email }}"
                    class="mt-2 w-full rounded-2xl border-2 border-[#1f2937] px-5 py-4 text-base shadow
                           focus:border-purple-400 focus:ring-purple-400 bg-purple-50"
                />
            </div>

            <div>
                <label class="block text-base font-medium text-[#1f2937]">New Password</label>
                <input
                    type="password"
                    name="password"
                    placeholder="Enter new password (leave blank to keep current)"
                    class="mt-2 w-full rounded-2xl border-2 border-[#1f2937] px-5 py-4 text-base shadow
                           focus:border-indigo-400 focus:ring-indigo-400 bg-indigo-50"
                />
            </div>

            <!-- Actions -->
            <div class="flex gap-4 justify-end pt-6">
                <button
                    type="submit"
                    class="rounded-2xl bg-[#1f2937] text-white px-6 py-3 text-base font-semibold shadow-md hover:opacity-90"
                >
                    Save
                </button>
            </div>
        </form>
    </div>
</main>

<script>
function selectAvatar(imgElement) {
    const src = imgElement.dataset.avatar;
    const preview = document.getElementById("avatarPreview");
    const input = document.getElementById("avatarInput");

    // Update preview and hidden input
    preview.src = src;
    input.value = src;

    // Highlight selected avatar
    document.querySelectorAll('#avatarOptions img').forEach(img => {
        img.classList.remove('ring-4', 'ring-blue-500');
        img.classList.add('border-transparent');
    });
    imgElement.classList.add('ring-4', 'ring-blue-500');
    imgElement.classList.remove('border-transparent');
}
</script>
</x-layout>
