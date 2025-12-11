
<x-layout>
    <x-navbar></x-navbar>

  <main class="flex-grow max-w-7xl mx-auto p-6 md:p-12 grid grid-cols-1 md:grid-cols-3 gap-12">
    <!-- Left: Contact Form -->
    <section aria-labelledby="contact-heading" class="md:col-span-2">
      <p class="text-gray-500 text-sm mb-1">Information about us</p>
      <h1 id="contact-heading" class="text-3xl font-semibold mb-8">
        CONTACT US FOR ANY QUESTIONS
      </h1>

      <form id="contactForm" class="space-y-6" novalidate>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <label for="name" class="block mb-1 font-medium text-gray-700">Your Name</label>
            <input
              id="name"
              name="name"
              type="text"
              required
              class="w-full rounded-md border border-gray-400 px-3 py-2 focus:outline-none focus:ring-2 focus:ring-red-600"
              placeholder="Enter your name"
            />
          </div>
          <div>
            <label for="email" class="block mb-1 font-medium text-gray-700">Your Email</label>
            <input
              id="email"
              name="email"
              type="email"
              required
              class="w-full rounded-md border border-gray-400 px-3 py-2 focus:outline-none focus:ring-2 focus:ring-red-600"
              placeholder="Enter your email"
            />
          </div>
        </div>
        <div>
          <label for="phone" class="block mb-1 font-medium text-gray-700">Phone Number</label>
          <input
            id="phone"
            name="phone"
            type="tel"
            class="w-full rounded-md border border-gray-400 px-3 py-2 focus:outline-none focus:ring-2 focus:ring-red-600"
            placeholder="Enter your phone number"
          />
        </div>
        <div>
          <label for="message" class="block mb-1 font-medium text-gray-700">Your Message</label>
          <textarea
            id="message"
            name="message"
            rows="7"
            required
            class="w-full rounded-md border border-gray-400 px-3 py-2 focus:outline-none focus:ring-2 focus:ring-red-600"
            placeholder="Type your message here"
          ></textarea>
        </div>
        <div>
          <button
            type="submit"
            class="bg-red-600 text-white px-6 py-3 rounded-md font-semibold hover:bg-red-700 transition-colors duration-300 focus:outline-none focus:ring-2 focus:ring-red-600"
          >
            ASK A QUESTION
          </button>
        </div>
      </form>
    </section>

    <!-- Right: Contact Info -->
    <aside class="space-y-8 text-gray-900">
      <section>
        <h2 class="text-xl font-bold">Phone HUB</h2>
       
      </section>

      <section>
        <h2 class="text-xl font-bold">Call Center</h2>
        <p class="font-semibold mt-2">Working Hour:</p>
        <p class="mb-4">Everyday 9:00Am to 6:00Pm</p>
        <div>
          <p><span aria-hidden="true" class="mr-1">☎</span>Ph:09-650004732</p>
          <p><span aria-hidden="true" class="mr-1">☎</span>Ph:09-956486432</p>
        </div>
      </section>
    </aside>
  </main>

  <!-- Scroll to top button -->
  <button
    id="scrollTopBtn"
    aria-label="Scroll to top"
    class="fixed bottom-8 right-8 bg-white border border-gray-300 rounded-full p-4 shadow-lg hover:bg-gray-100 focus:outline-none focus:ring-2 focus:ring-red-600 hidden"
    title="Scroll to top"
  >
    <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-gray-700" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2" >
      <path stroke-linecap="round" stroke-linejoin="round" d="M5 15l7-7 7 7"/>
    </svg>
  </button>

  <script>
    // Scroll to top button functionality
    const scrollTopBtn = document.getElementById('scrollTopBtn');
    window.addEventListener('scroll', () => {
      if(window.scrollY > 300) {
        scrollTopBtn.classList.remove('hidden');
      } else {
        scrollTopBtn.classList.add('hidden');
      }
    });
    scrollTopBtn.addEventListener('click', () => {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });

    // Basic form submission handling
    const form = document.getElementById('contactForm');
    form.addEventListener('submit', (e) => {
      e.preventDefault();

      // Simple validation check (HTML5 also validates)
      if (!form.checkValidity()) {
        form.reportValidity();
        return;
      }

      // Normally here yfou'd send form data to your server via fetch or XHR
      alert('Thank you for contacting us! We will get back to you soon.');

      form.reset();
    });
  </script>

</x-layout>

