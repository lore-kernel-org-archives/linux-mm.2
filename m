Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C547860A2616
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 18:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU0+OErg
Received: by kanga.kvack.org (Postfix)
	id D67596B05B5; Tue, 29 Dec 2026 13:09:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D17E96B05B6; Tue, 29 Dec 2026 13:09:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C064E6B05B7; Tue, 29 Dec 2026 13:09:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9307B6B05B5
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:09:04 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 100D0C0A3D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:04 +0000 (UTC)
X-FDA: 85597807008.07.AF8C840
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 41674180007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 18:09:02 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aU0+OErg;
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798567742;
	b=4+Axc0LQVj1fc24yXcMEM4Xcfeq67a2QX3tMEldnDA9MHnwt2QWfV909yzKNWvR7IRcuxE
	7nK7jEFieLDukC6Jehv98JEcBv8Y/GFLKw3EGzNSXdeWwBs/af05OOMx9+7a4kLatP6h7g
	NShvzp4OKyqAhdlr1PAHWzzm6pqe2pg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798567742;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1jeqYOYys2HbScvlIxcBF4k5+MkMLde0tNZ9GH4wtEo=;
	b=6llSiFeWLpv3E+LIC5BHMflQ9RDpLF61ukI5SyDskNiKUztEmJI7PF6w5zx7qTNY/xuBLz
	WHL5mrYrYiDFHEzazh9GeYvTYRbkF430RRVOjKoEdNoaAt14rrPFUgMFF6VfgUIOC9PLWH
	eNR2FUBIh64ZdM5Npg/Tp6Vk79odjAo=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aU0+OErg;
	spf=pass (imf06.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BBB5A612EB;
	Tue, 29 Dec 2026 18:09:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55801F008B0;
	Tue, 29 Dec 2026 18:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567741;
	bh=1jeqYOYys2HbScvlIxcBF4k5+MkMLde0tNZ9GH4wtEo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=aU0+OErg+KQpVVUe7v9bEPQmmhgbwLg0eNJi3HZxmrWDoMgH1QfWYuKWonir1XLMc
	 lY70y1sWMquO/JCoNEORpgfx0F5KDGblMQlfCFhXqAjQCoWUAO/vvgYSDSZZ8ffZr8
	 h+MZ1fFq7ofKQznW+3Hq5DH15XWN0S3Xsht0UKRbUdYw1l+QPzp5VlpZzt0Hw4145T
	 CwP+fuUjIN6wEH8ZzQvUstCuworm3S771eGmA1NCq+IXlLIQgwm/gHHrWzptt52OKS
	 tB1RgbMx3NGokZdMtuKs5F8m85zsr1iLCYsDG1LkZhxUiGLkrhGxow9LYA5fsPDEav
	 psNVmWYophMpw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Rob Herring <robh@kernel.org>, 
 Saravana Kannan <saravanak@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 x86@kernel.org, liveupdate@lists.linux.dev, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org
In-Reply-To: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
Date: Tue, 29 Dec 2026 13:08:49 -0500
Message-Id: <179856772924.942462.14275840306563670068.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6480; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=Cyh1puzfzAfU8d9FXaSeZMjIJLG/5ioCLERADgj3rCM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrM/czvH4ZdqDSnn6Ap0Lt1U4UFVgccTaPvfyEU
 uedKJpevYaJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazP3MwAKCRC7dyhM23N6
 3vNTD/4jJZddP1KGk7GaGRbGdTdyLezTQI5KPQ2pZ89YqvxO3Tv/DwOUTWJAIa6TileY243pFgO
 B+OChLbWTnTR2/wxMmX8KGp5OqfSImX91xlB7hDvF25qes/fbBNlHHojfyW9S3Zshh4QU1qbIbq
 jRGfnVWWr9zqrDkGIjSFnajeyc+lcsF+UNxfxlllBCNV69TFzHjub6ygeB5p807ef07MTgv01j/
 otB7rpql6rBSvJbJmfb+S6ShEmxV4CUSF9UWK4zNwmuPk8zJZBiTLTxVrgcvOa6UzyBI0HKMhRQ
 jH1jGUhCilHD5deCAflUfwmc9w5PNiLbbsYrAVhiL4PZ1/MxlHJFb/k2ozpd4kSlcg4BwKUEgH4
 xGLhcWIdKXzE9ohPPWix1pWc8NJn7O0WYHztSI/AUyhPyJE5gRQE5M/faunAPmFdARykRdRNzkA
 cfomUwkZB6acpW9LW5Tk7NmP0VainC3KMF1IVpOoV6I7skNf1ahH7koHRK7S5oM2mIbtLCgrmJ4
 gS6uxM4W0mk6DX92C8+yEy5xJGbiglcrrVr1/szsbIGRAHeDFDy8wxJaEL6pz2L8TOoGl4lfvq1
 5VC89kanT0A1FwgDiW+oS5DoiXlomGMg4Nl1Nix+LQiTcupRmAqb8PR5AdSUE3Rn06DkWNICDK8
 ifHCJW9KWnR6STA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Queue-Id: 41674180007
X-Rspamd-Server: rspam03
X-Stat-Signature: y61a9hq4pwb3eozyrebxr1xnmmi1uwhj
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798567742-7904
X-HE-Meta: U2FsdGVkX19Qmkk42zUWlyf45v174nNDHFdFMXVuyoLh8opcOrq0gndqU8JNTfNAqOqxzAteOG4HHHxtBG3yX1nbUKL/bE7v1WtYAXo+tY29lvZFvyY78btC57PQl530FuwNKooHv+pt+Ohur4J78wfu/2vtJ9tzsCiaQkeG6/QDPF7wQk9mhItJRL1flnOFpVKxsaWsMD2hVgZVvxIDPzOKmwFN4joIU4e5MlJldt6MiEEnEwcWMyzEFTGFChQ+cEwxG3shTkZ4wqv42G7D+ZWMN2YJWKDanRmpP0o+1qSgTmr0wtkJx7gxcWp7V688T0nLkTIQDnapUZJ7xYA23iaIJW6CpxwMmJkZ9Vi1msPb9IOUqyJKXfI2minkDIQkaWWeSWAehb25OMUHbLSWaK9oq6BhFAOakSJACkEQucUA01iKOkikuD6U8rj5JkYt/P7QFfz5wTkjzf72YNSFQ0MfxtuZiAxbiwSYlk0WnxjcsPCBoCtybowVkuA9cx8AV3BAtFt3x93NSKXPh0mzIqWMYbfGIO3cXpJjfxdRjVFSo6nYv+pmIRRPTWLIJr+LOiVJcv+7STxlPZrTjLlyMKnL4GdpjrWczFDGMjaGCkM3zrcX+g6HOjFw2OEU3vdb7msMJw0Ui0sLglJn1UMLanpGONjlZjL87tUt/1qidlMSYBPZfizrq4qge4NFoBID9ivJfZ/KjdZPlqOazf1EwhcVY91vu2i5zfi1/+oJLOlXOH1UsOYc7MzovTSXzzqlWtwdken1XWWBEeKmM7IegfHxQkrAGqmwbcc1i/S7oJ8uX8xnCVcjkEvr06ntqPG2AVSqQQqCBZuQkhJGB8z9T6RuGPzssSWGYMrVI3oxvxTqc13IhN3cDX26/wLoj2HR/L/O61EqaWSU7rpd6kOeii52jnIES1AKrasi9pOicHUYORvKdWhzWwEc6Qt4UqZS1oQGfy6csKYUl/BclkY
 wBL9hfrN
 19NLLW3CvviGEgxcLuFVzRZBL/VsLJeOxY4Ov0kxzg02RiAOsw5k5NncZh/X74jw5HOO0QgZVD+eAtaBgsBprbx2IWBEYpcWK8+/NW1f3GVkLmhMjOUSg8MMpVdMptvqs+4VjB8296XHcVvEMatU+CtZKaf6AU0rYUNZtyQdYPxvD3qcaSPC0/lAlbrR9rlsxCViS28Rt9M5a7Sy+98lsibIxld35tydgvGDtLU2XoBbevTIrHAsDpdcTSovC52KiHeH4AiTQXNKwU2lM5TOTdSGTGA7yk0UVfCxUM2/C0QWNiS0PNCBHhqxNsUXZQk7LP/uZPf6Zcm7t9huHrd3GqrWOmlUp6iNK9aeSvDqQ3zq/rjCD4IcG83ZD/sF2HWJTKC1BjyeFZE/1nBlREX11OVMZf8C9/zTji+ggxHaTFtLBY7YYOkOVNZBMsCXTukFPToj/DKG3lGXMx8UHrEwVSPL8xdNH67kptwxxXrUfmkf49dr23A+Ig5LJm+kmHA2XK5th79l4l9+Z7i5IsybBvzaJ/Uct/Z2RePJ/uVIXjmjBAITtMCLFys/S9QMhzX+abavBJxkmbtcJLmA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> At Meta, our rollout needs to stop if the new kernel rejects the KHO
> handover. For example, if it doesn't recognise the handover FDT's
> compatible string, it can boot normally with all the preserved state
> lost. LUO's incoming/state reads "none", as on a cold boot. We log
> "disabling KHO revival", but our fleet collector reads procfs and sysfs
> and can't rely on kernel logs from every host.
> 
> Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
> handover from an ordinary boot. "revived" means the kernel accepted the
> handover and reserved the preserved memory. LUO reports the outcome of
> restoring sessions separately.
> 
> The state starts as "none". kho_populate() sets it to "failed" as soon
> as it is called, and kho_memory_init() only sets it to "revived" once
> the preserved memory has been reserved, so the error paths in between
> don't need to touch it.
> 
> early_init_dt_check_kho() and add_kho() can also give up on a handover
> before they call kho_populate(), so they set it to "failed" themselves.
> For example, after a kexec from v7.3 an arm64 kernel finds
> linux,kho-scratch in the device tree instead of linux,kho-bootmem.
> 
> KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
> file, kho_sysfs.c. kho_init() sets it up before checking whether KHO is
> enabled, because a rejected handover still needs to be reported even if
> it is disabled.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho    | 11 +++++
>  .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
>  Documentation/admin-guide/mm/kho.rst          |  8 +++
>  MAINTAINERS                                   |  1 +
>  arch/x86/kernel/setup.c                       |  1 +
>  drivers/of/fdt.c                              |  4 +-
>  include/linux/kexec_handover.h                |  3 ++
>  kernel/liveupdate/Makefile                    |  1 +
>  kernel/liveupdate/kho_core.c                  | 25 ++++++++++
>  kernel/liveupdate/kho_internal.h              | 14 ++++++
>  kernel/liveupdate/kho_sysfs.c                 | 49 +++++++++++++++++++
>  11 files changed, 119 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
>  create mode 100644 kernel/liveupdate/kho_sysfs.c
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> new file mode 100644
> index 000000000000..a535a394ef44
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,11 @@
> +What:		/sys/kernel/kho/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of the incoming KHO handover:
> +
> +		- "none": No handover was passed to this kernel.
> +		- "revived": The kernel accepted the handover and reserved
> +		  the preserved memory.
> +		- "failed": The kernel rejected the handover.
> +Users:		system monitoring
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 63ad884ab34f..26f27c94990b 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -19,6 +19,9 @@ Description:	read only
>  		- "deserialized": The sessions can be retrieved.
>  		- "failed": Deserialization failed. Opening /dev/liveupdate
>  		  returns -EIO.
> +
> +		See /sys/kernel/kho/incoming/state for the status of
> +		the underlying KHO handover.
>  Users:		system monitoring
>  
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 2535606a0d27..51ecf29599b8 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
>  faster root cause analysis when issues only occur in specific kernel
>  transition scenarios.
>  
> +sysfs Interfaces
> +================
> +
> +``/sys/kernel/kho/incoming/state``
> +    Status of the incoming KHO handover.
> +
> +See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
> +
>  debugfs Interfaces
>  ==================
>  
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 875e1f32d5e7..7219e457b330 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
>  S:	Maintained
>  C:	irc://irc.oftc.net/liveupdate
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
> +F:	Documentation/ABI/testing/sysfs-kernel-kho
>  F:	Documentation/admin-guide/mm/kho.rst
>  F:	Documentation/core-api/kho/*
>  F:	drivers/of/kexec.c
> diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
> index 19fc8e1714e6..248f8f616954 100644
> --- a/arch/x86/kernel/setup.c
> +++ b/arch/x86/kernel/setup.c
> @@ -469,6 +469,7 @@ static void __init add_kho(u64 phys_addr, u32 data_len)
>  	if (!kho) {
>  		pr_warn("setup: failed to memremap kho data (0x%llx, 0x%llx)\n",
>  			addr, size);
> +		kho_set_incoming_failed();
>  		return;
>  	}
>  
> diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
> index ecc923102622..7dadaf44833f 100644
> --- a/drivers/of/fdt.c
> +++ b/drivers/of/fdt.c
> @@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
>  		return;
>  
>  	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
> -				      &bootmem_start, &bootmem_size))
> +				      &bootmem_start, &bootmem_size)) {
> +		kho_set_incoming_failed();
>  		return;
> +	}
>  
>  	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
>  }

Let's make this a bit more defensive. Only skip setting "failed" when
both "linux,kho-fdt" and "linux,kho-bootmem" are absent:

    if (!of_get_flat_dt_prop(node, "linux,kho-fdt", NULL) &&
        !of_get_flat_dt_prop(node, "linux,kho-bootmem", NULL))
        return;

    if (!of_flat_dt_get_addr_size(node, "linux,kho-fdt",
                      &fdt_start, &fdt_size))
        goto set_failed;

    if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
                      &bootmem_start, &bootmem_size))
        goto set_failed;

    kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
    return;

set_failed:
    kho_set_incoming_failed();

-- 
Pasha


