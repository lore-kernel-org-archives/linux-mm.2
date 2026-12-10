Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08EC9606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=xGjQ6xQU
Received: by kanga.kvack.org (Postfix)
	id 96FCA6B05D0; Wed,  9 Dec 2026 19:33:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9216D6B05D1; Wed,  9 Dec 2026 19:33:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74C0F6B05D2; Wed,  9 Dec 2026 19:33:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 473056B05D0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:33:05 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3B8E8A8182
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:01 +0000 (UTC)
X-FDA: 85526198562.05.050C543
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3B83B1C000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:32:59 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=xGjQ6xQU;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862779;
	b=70zQYyOu+r84Cfk4blDl57ONB4fQbTOW1BtjpQkJhaIaz/VXkDOiGouMxHTbBYeKzdt1T7
	zqG+/BEPwXTFMdIUURW8h22o85JNFzQ/+T86sAzltuuioCXECax6ickDJ8Adki9EjcnuaM
	vcQVU1/psZmkuzbIRjGqiblv2VTqaNg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWwAAh06s0EEK4vKc8HxCvN5mpK8h9LcH36wmTGWxgI=;
	b=GgjKeqW37LUAt/Dra9TZfmNWe2n7Vm+ebKS5H5olfsUb5cpwN+5TE2DTcidwswk4OGnVu2
	jXQh64a6QenoSBE2dWKFQ+AYlAmCUworDO2n1vs18fjjpNLVvc8XIkVXEzF5r1cxeccEkZ
	Oef/SJ3Gz+XKBAO3UIBZApJMMQCCZ5U=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=xGjQ6xQU;
	spf=pass (imf18.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b32daac9d7so4131937b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862778; x=1797467578; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YWwAAh06s0EEK4vKc8HxCvN5mpK8h9LcH36wmTGWxgI=;
        b=xGjQ6xQUAyiOuZBcpfJs7YuEfz9HcRmAuPXACB98eELLNLJAy2uhcu9lmXKf85F+TA
         uVPXlTsk3WmGqM9JsP2Bco7JBKhyY7sRmLFol5b83YfCRWGx1jeXs2GxLP679jFYobiP
         /GHwMPXl897PBlDPNoihfzW1gInNPd6j5XAsU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862778; x=1797467578;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWwAAh06s0EEK4vKc8HxCvN5mpK8h9LcH36wmTGWxgI=;
        b=fflkH3LKiuIVAUdxBKVMRuHKkXSLd5mYEUUzNFCgMr/J8YptPs9EO9WNE312px8kZn
         QF8WllxqFrynChDugdhiqEVMxh+AtYTFl6KZiy03Sm2VqCDwqpq3DfM2m5uehzmXHMfO
         zK8izvdbH9cbi2MQWu+oxvZy3bl/qyeCFJTBmL1FIzBVw/otyd8HF9Hsx5Kf5xjJb/Wt
         mulAmZx9f2I7Fr1ECVHMGX72K0cWa7M+XCDKrhw5284p6GP1rSQrDRvuwUIVIOapeVOn
         98PsWB7Gk0egA4lyAQDdKHa1StbwaVg59WeERHECnlxXDu9kAGGcnJ2mCWYFcIZWYjqw
         YqJQ==
X-Forwarded-Encrypted: i=1; AL+hErG9avK2ESW4Vj5c5vKa1niXad72fVQ36hNJ6V/tCCvMxq6zzUGGh9XILE8N7exu+Z8xETPC9Klwyw==@kvack.org
X-Gm-Message-State: APuU4Z/8kvJB3jp+UBslP07jc97KmohuiczvOSud98fVl3ZXaQ0zoCy3
	zkKGavwcYJHR2xdlFZtQiQwl5TR7y+9uicmU/mM9WvaOm1mNidlqL8DVjIdJd1ot/fk=
X-Gm-Gg: AZFdTZfTuLf38QtIpmv0mtKP4CMAVyR3gK7KGKT0ri0sINQ1AzbSB7XA8oxR15UTMaP
	WxkuBWudYfVn8l62xVATbrFY3xIguadK89fY5ZeeJx0yQs6PaIIAdetrTGccMUGFFa57y7GBAxS
	YaXdA6CmdtChcPWLhH0JV0H5wDV7Fig6QV71OgX5SwhN1fZDxe9G1euvgxu982FqylXIQP14znb
	ozNBR1ZTYlHW4Bfy6ipeF8IRiIUE1ba0soc4UhZZps9G+XorZVb6VTj6KFWjy5etO4q2+UorN5M
	ZWEcaUuIaC4pGwE2iE6Jme6srX8hHLLqlkjnryHjbKEKPeGXEtHIFHogV/22esMLo3Z4z29h1hl
	pHJBnS/H8NoBNSjaz7e84wiPrUPRo3Ir1QnZDlqEdKRlm0t36RG6gWbxtVvNHSn3ZdHCjwwF4AD
	i9rTzDMNDPpbXHaKMOyapgZ5wE+3xzNiwHDxYilwHftp4l0d/WPNn0tumhcmrwgnA3GglY0ZvNm
	5+OevNITTwwYcdrJh6vjvvwattGg+RoANxQ+iBi2LQBp/XMniOg9ifHN9Eq7dwew3MK9OORwTS/
	idUoayrQWwyh0cBszRdOt3Niw/ZFNy07AOnp6ekcY53cEDQ+M5AKxI0eU1xjeioLUyT/STO7vtK
	9IhpVWtgJARMuyrUgIrtJ9Ar74lLXvLaNTz7EcRNXfJGP3gb2rY03xwl4FZbk/DJscFqx9PYceV
	DXiXvg3L7vBU/r9jo9c2gdnCjtjhLJ1h5Umh7pW6XOlb4VzwLQdc+VkGiikQ2GOO4qeUYLqIJNu
	QVnHsdmKrV3mBs54dI=
X-Received: by 2002:a05:690c:6f8d:b0:8b5:4c82:4741 with SMTP id 00721157ae682-8b74866f1d2mr4958407b3.8.1796862778306;
        Wed, 09 Dec 2026 16:32:58 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364e9da9sm17636197b3.2.2026.12.09.16.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:57 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:55 -0500
Message-ID: <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 3B83B1C000E
X-Rspamd-Server: rspam03
X-Stat-Signature: h96z7i1kspi3cmskrubif3jei43zffgx
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796862779-589541
X-HE-Meta: U2FsdGVkX1/6Tn9I2XteiO7X9zz10ethmzH+SNuPGWUbF8ZLxMX19XXrUZOoBgm+DZ8+HPlM/CsD1PVjbqhauHO/Ot1eOzQYTcd8H6OXk7f+xEhlv5JEZGVM/t5xreg3J7MESYsYuCGezEFK7mO6XKfZaxBg9xRDYAS/cJlvDuRxmPSHfPUv+/SucnHWqTrqoNvnGNhKsZko8IYfI7sDyYdWorlqPFVgsnZqn1P54woewfoe+PL7f1FVrQBkho8C2+TzsKhIPPHBy4twYJkrFtE3oACPU7oRVjkLRr2pybk8PdrCxEVKT2NH+kast0J1dKhpniFNR1lewpgnK4UMSZ0bz0pagqbTqJQLFevNVj2Ud+a9GPNjTfNtxjQLhD32GqmehYsR0q2aRFxRwJ5/XFlIvuoZhTQXMLj5BfAkr/4wOmKXp/AO5mT+KZClpmvp3Ow7QdcdM0KTTKqzxtyQoHMRxI8OWTdfza2PRuGX9gZPtkYgHMYMPN7FP+MU+pz77cWkH7R8W/5PaRMuPR3/hLkZeLH6NX000edfzgaerU8ot7aidpO8/Q9PKr4csHUfCaQ49pdRokM04i3qax3TGg/rCFHFijM/J/mgrtXY25hJbO6ZNGDQFAt2hLYTMztJxD387jmZxcKqo2W8G1W+2CHa4vrbwrraybkZs6roDqCT6ORIEtsK2X9W1R09O+vQLKfoYU+yqYWZg/HZdZS4y34MahizaibKEd6/y8DmlkLkO25h/xpm9y8379PicJNytJHzlbcgHS6wie3gNtQzUzlZLpoBtVpT8bX7s9BvNPkuYhq4ju1peNpLEgDHeF87FvG3I898Cz9IKUv5njxo0ftxruwqFFaHcGRnIW/bbIYPQmQc1Y3ldPwyRidaC32qKWd7JuTI408ytUln5sGbvED37ZdUvRzVyOfbSIZuq4ZUSDvIHcj5fQk8nXBAbH3PgyNa2jv0DVL/bEp8HA+
 z6owNwfb
 nidQW+d1zfN2i7jK2N4IRyJk8uXf0/F7Tz5DeXdgJUrJwEdviAsP2wRco5LkGfoTO9BTRjYZJxv9ckaBbAz+LYsO5coM6oW8g6K2wb1OT24TSOvJIhil1d/3bWmiuYaU8O3jh7BKWDnuvwwzD0MrIQdTxPG4Mfw6Q3ADJTxLCqyv7ocv/3sYml9zccjGGoevz2W4HpecFQkc1bS+twa+p6tkrlPy6DXqGAfpoxwC7UN/hYWM8R6VdUz6I57pKLmnQNnThe0CoiDQncAe4qgawoMJn+F6EtJMOu9kvCLid7nYxL8PR+jqOQ0GLq13J9MnbaFV2cL+4ucJsUMf/QZCcfWDBJtkDXxjOLDd0WlO2rEsUx3kTRw63N7dRlBMFRfs7SCKEz3kTNovXi6b48VPnDL8KK/wVcMnIf+sWKUpGXlsgToxjVx/YqNqlOe9brrjzm+SG4H9VY7VqXot9mJf9loQmfHuxx01LMcAFt7DeLjwRSU359ciKX969c7JwIou+A+0Kmz8igeWPPOev/lpY15UysXaZJ2/EciMVDI15WT8j2GPi9iPgSpRb4jkjmVi9KC6ElOHC/Lq5z7GUlkbL2yecllfuOK3MocbX9Ij4iwjLH6+xUQ8f2kuSQDMUJ/b/5ChwjTFM/gBzgz+uiWMA3z0STWxPqH7t1oqW/7MvcL1o/is67r2e4bhsVM9ReMraRnOZKpKYCsjyilzoWpsRyMyOzkBRAunjDK1c86Bj5Zhts71LOURd0v4hEgrBbPp9T+Aqu0ThdNRHD2pfyxDwhncrYoe2asqOvfJwAZkhANuw/5aDFxU7wfY/IAqBiiAGH2G73kRulSUfNXXx1HV4r1LAMl/cAgn1xUhMBNSMw5HX9dtqAzXR9/GGg36DuIxfEA9850cnFUSJ5onoPh5RrGuJwJ3+wZ4uJZMDgF7Qq3KWtN0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VM_SEALED_SYSMAP isn't really a VMA flag, it's an alias for VM_SEALED or
VM_NONE depending on CONFIG_MSEAL_SYSTEM_MAPPINGS. Every caller of
_install_special_mapping() on an architecture which supports sealing
system mappings has to remember to pass it, and it keeps those callers
on the legacy vm_flags_t API.

Let's instead have __install_special_mapping() seal the mapping itself
when mseal_system_mappings() says so. The callers still pass
VM_SEALED_SYSMAP, which no longer changes anything, so the next patch
removes it.

The only special mapping on these architectures which didn't already
pass VM_SEALED_SYSMAP is the x86 uprobe trampoline, which is now sealed
as well. The previous patch makes sure that's safe.

Since this seals all special mappings, the architecture opt-in now
requires that none of them are moved or unmapped.

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/userspace-api/mseal.rst | 3 ++-
 init/Kconfig                          | 5 ++---
 mm/vma.c                              | 2 ++
 mm/vma.h                              | 5 +++++
 security/Kconfig                      | 3 ++-
 5 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index c039d782f9f5..060c9829306b 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -133,7 +133,8 @@ Use cases
 
 - System mappings:
   The system mappings are created by the kernel and include vdso, vvar,
-  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+  vvar_vclock, vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+  uprobe trampolines (x86).
 
   Those system mappings are readonly only or execute only, memory sealing can
   protect them from ever changing to writable or unmapped/remapped as different
diff --git a/init/Kconfig b/init/Kconfig
index c8a7cfa60a6e..833b7f6c44ee 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -1956,9 +1956,8 @@ config ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
 
-	  To enable this feature, the architecture needs to update their
-	  special mappings calls to include the sealing flag and confirm
-	  that it doesn't unmap/remap system mappings during the life
+	  To enable this feature, the architecture needs to confirm that it
+	  doesn't unmap/remap any of its special mappings during the life
 	  time of the process. The existence of this flag for an architecture
 	  implies that it does not require the remapping of the system
 	  mappings during process lifetime, so sealing these mappings is safe
diff --git a/mm/vma.c b/mm/vma.c
index da7f3b077007..c72567c5d087 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -3718,6 +3718,8 @@ struct vm_area_struct *__install_special_mapping(
 
 	vma_flags_set_mask(&vma_flags, mm->def_vma_flags);
 	vma_flags_set(&vma_flags, VMA_DONTEXPAND_BIT);
+	if (mseal_system_mappings())
+		vma_flags_set(&vma_flags, VMA_SEALED_BIT);
 	if (pgtable_supports_soft_dirty())
 		vma_flags_set(&vma_flags, VMA_SOFTDIRTY_BIT);
 	vma_flags_clear_mask(&vma_flags, VMA_LOCKED_MASK);
diff --git a/mm/vma.h b/mm/vma.h
index 0dacecb7ba27..5107c29e92e8 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,6 +799,11 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+static inline bool mseal_system_mappings(void)
+{
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+}
+
 #if defined(CONFIG_STACK_GROWSUP)
 int expand_upwards(struct vm_area_struct *vma, unsigned long address);
 #endif
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..a773985726a3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
+	  uprobe trampolines (x86).
 
 	  A 64-bit kernel is required for the memory sealing feature.
 	  No specific hardware features from the CPU are needed.
-- 
2.56.1


