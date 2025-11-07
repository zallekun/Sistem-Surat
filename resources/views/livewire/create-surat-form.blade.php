<div class="create-surat-form">
    <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
        <div class="p-6">
            {{-- Single Title --}}
            <h2 class="font-semibold text-xl text-gray-800 leading-tight mb-6">Buat Surat Baru</h2>
            
            <form wire:submit.prevent="saveSurat">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    {{-- Left Column --}}
                    <div class="space-y-4">
                        {{-- Nomor Surat --}}
                        <div>
                            <label for="nomor_surat" class="block text-sm font-medium text-gray-700 mb-1">
                                Nomor Surat
                            </label>
                            <input type="text" 
                                   wire:model="nomor_surat" 
                                   id="nomor_surat"
                                   class="w-full rounded-md border-gray-300 bg-gray-50"
                                   readonly>
                            @error('nomor_surat') 
                                <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                            @enderror
                        </div>

                        {{-- Perihal --}}
                        <div>
                            <label for="perihal" class="block text-sm font-medium text-gray-700 mb-1">
                                Perihal <span class="text-red-500">*</span>
                            </label>
                            <input type="text" 
                                   wire:model="perihal" 
                                   id="perihal"
                                   class="w-full rounded-md border-gray-300"
                                   placeholder="Masukkan perihal surat"
                                   required>
                            @error('perihal') 
                                <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                            @enderror
                        </div>

                        {{-- Tujuan --}}
                        <div>
                            <label for="tujuan_jabatan_id" class="block text-sm font-medium text-gray-700 mb-1">
                                Tujuan <span class="text-red-500">*</span>
                            </label>
                            <select wire:model="tujuan_jabatan_id" 
                                    id="tujuan_jabatan_id"
                                    class="w-full rounded-md border-gray-300"
                                    required>
                                <option value="">Pilih Tujuan</option>
                                @foreach($tujuanJabatanOptions as $jabatan)
                                    <option value="{{ $jabatan->id }}">{{ $jabatan->nama_jabatan }}</option>
                                @endforeach
                            </select>
                            @error('tujuan_jabatan_id') 
                                <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                            @enderror
                        </div>

                        {{-- Lampiran --}}
                        <div>
                            <label for="lampiran" class="block text-sm font-medium text-gray-700 mb-1">
                                Lampiran
                            </label>
                            <input type="text" 
                                   wire:model="lampiran" 
                                   id="lampiran"
                                   class="w-full rounded-md border-gray-300"
                                   placeholder="Contoh: 1 bendel (opsional)">
                            @error('lampiran') 
                                <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                            @enderror
                        </div>
                    </div>

                    {{-- Right Column --}}
                    <div class="space-y-4">
                        {{-- Fakultas --}}
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">
                                Fakultas
                            </label>
                            <input type="text" 
                                   value="{{ $fakultas_name }}" 
                                   class="w-full rounded-md border-gray-300 bg-gray-50"
                                   readonly>
                        </div>

                        {{-- Program Studi --}}
                        @if(!$isStaffFakultas)
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-1">
                                Program Studi
                            </label>
                            <input type="text" 
                                   value="{{ $prodi_name }}" 
                                   class="w-full rounded-md border-gray-300 bg-gray-50"
                                   readonly>
                        </div>
                        @endif

                        {{-- Tanggal Surat --}}
                        <div>
                            <label for="tanggal_surat" class="block text-sm font-medium text-gray-700 mb-1">
                                Tanggal Surat <span class="text-red-500">*</span>
                            </label>
                            <input type="date" 
                                   wire:model="tanggal_surat" 
                                   id="tanggal_surat"
                                   class="w-full rounded-md border-gray-300"
                                   required>
                            @error('tanggal_surat') 
                                <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                            @enderror
                        </div>

                        {{-- Sifat Surat --}}
                        <div>
                            <label for="sifat_surat" class="block text-sm font-medium text-gray-700 mb-1">
                                Sifat Surat <span class="text-red-500">*</span>
                            </label>
                            <select wire:model="sifat_surat" 
                                    id="sifat_surat"
                                    class="w-full rounded-md border-gray-300"
                                    required>
                                <option value="">Pilih Sifat Surat</option>
                                @foreach($sifatSuratOptions as $sifat)
                                    <option value="{{ $sifat }}">{{ $sifat }}</option>
                                @endforeach
                            </select>
                            @error('sifat_surat') 
                                <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                            @enderror
                        </div>
                    </div>
                </div>

                {{-- File Upload - Full Width --}}
                <div class="mt-6">
                    <label for="file_surat" class="block text-sm font-medium text-gray-700 mb-1">
                        File Surat (PDF) <span class="text-red-500">*</span>
                    </label>
                    <input type="file" 
                           wire:model="file_surat" 
                           id="file_surat"
                           accept="application/pdf"
                           class="w-full text-sm text-gray-500 
                                  file:mr-4 file:py-2 file:px-4 
                                  file:rounded-full file:border-0 
                                  file:text-sm file:font-semibold 
                                  file:bg-indigo-50 file:text-indigo-700 
                                  hover:file:bg-indigo-100"
                           required>
                    @error('file_surat') 
                        <p class="mt-1 text-sm text-red-600">{{ $message }}</p>
                    @enderror
                    
                    <div wire:loading wire:target="file_surat" class="mt-2">
                        <span class="text-sm text-gray-500">Sedang mengupload...</span>
                    </div>
                </div>

                

                
            
                
            
                <!-- Action Buttons -->
                <div style="margin-top: 24px; padding-top: 24px; border-top: 1px solid #e5e7eb;">
                    <div style="display: flex; justify-content: flex-end; gap: 12px;">
                        <a href="{{ route('staff.surat.index') }}" 
                           style="padding: 8px 16px; background-color: #6b7280; color: white; text-decoration: none; border-radius: 6px; display: inline-block;">
                            Batal
                        </a>
                        
                        <button type="button"
                                wire:click="saveDraft"
                                style="padding: 8px 16px; background-color: #4b5563; color: white; border: none; border-radius: 6px; cursor: pointer;">
                            Simpan Draft
                        </button>
                        
                        <button type="button"
                                wire:click="confirmSubmit"
                                style="padding: 8px 16px; background-color: #2563eb; color: white; border: none; border-radius: 6px; cursor: pointer;">
                            Kirim ke Kaprodi
                        </button>
                    </div>
                </div>
            </form>
        </div>
    </div>
    
    {{-- SweetAlert2 --}}
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        document.addEventListener('livewire:init', function() {
            Livewire.on('show-submit-confirmation', function() {
                Swal.fire({
                    title: 'Konfirmasi Pengiriman',
                    text: 'Apakah Anda yakin ingin mengirim surat ini ke Kaprodi untuk review? Surat yang sudah dikirim tidak dapat diedit kembali.',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#4F46E5',
                    cancelButtonColor: '#6B7280',
                    confirmButtonText: 'Ya, Kirim!',
                    cancelButtonText: 'Batal'
                }).then((result) => {
                    if (result.isConfirmed) {
                        @this.submitForReview();
                    }
                });
            });
        });
    </script>
</div>