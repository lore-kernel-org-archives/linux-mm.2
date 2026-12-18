Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B38AC606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 23:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RDHZfTtY
Received: by kanga.kvack.org (Postfix)
	id 89E9A6B064A; Fri, 18 Dec 2026 18:57:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84F586B064C; Fri, 18 Dec 2026 18:57:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 744476B064D; Fri, 18 Dec 2026 18:57:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 51A506B064A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:57:07 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C469DA0A80
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:57:06 +0000 (UTC)
X-FDA: 85558767252.29.DB2E10E
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf25.hostedemail.com (Postfix) with ESMTP id E81C4A000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 23:57:04 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RDHZfTtY;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of vipinsh@google.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=vipinsh@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797638225;
	b=UloY7e106pkIx6Lkht2r6Yrtph/L9zZ2TQtlUfvCE+UVw1HIzdVecjU+r3J9qLWW9GanoG
	ThY0R+6pV8qGbdu/V03KW6CAK9TBaZ1V97/kUWAOyeB7Lm7oVSyEnzIUcSebGPu1ft75fI
	1f1W+R/2dvXSf5gmAWZ64Q/b/IOkfvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797638225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
	b=cpaHzkbJv3OpRJwJs0JigxCx9fJDe5Pl8KectDLYGje9csuJczs3HHIGM4aarOFtyIO7oT
	05VxditnAKTiMa5RcPPaIOrNSq/KO2b/mrXYZ5AzCU4U4kh25MITnYyYgDPVh5fVa/xmVg
	pgIwc34vJMGTCaKiukCi3xLjhYXStpA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RDHZfTtY;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of vipinsh@google.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=vipinsh@google.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f146d5607aso31745ad.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797638224; x=1798243024; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=RDHZfTtYsqD1FjA4ZjcMVUIifDf4POkQjDYaaE/sAMVWSv1z4SoN0xJnAyW/a4BfWZ
         526Of/OX7QMvRtiZOhR1EjPa2y9Nvv/eb4kpdLYcBgqPyDxbQI20IZwvjfH7oXcXLnc6
         X05OD1Ar5vU+T/6+5NkP3L+21ab8qlbJQUq2GaKNKdZFcz+KJupkA+MSf0pneAsCXLVe
         7NfiZjnBxNGoUWPdlx5RKxxy4btpG5mVgKybB2CtFv9RpR+GFPfRx+6ezmz3LipbPjAm
         0SDaE7q77KpPh397KBhnodO8/T5PIp4OcNvMz9oHCFv2zZ3KFZJnIXP+XKUS1WQ1ABMB
         zqAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638224; x=1798243024;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xpu+A406ej5M6vvyjX6prlfKK5uMkHSI9q6VpRRmA18=;
        b=sygb+lPyUZEjb7zWCIdsyTEGdM+F3hpkFenC7WttXPvrKm8Jf79oXrzIv6GIroAD3h
         TcPNqZFwD3Ho2F17IQiNAnR+THxAOPS+h/dcTUDRrZMNpAgVta8MlF4N8SAOVNKfUBPm
         8bjYYYm9VtIzX7jePQF9SbG/uZj1QleAGXXESj3Soi+Oq9ID+HtqVI+iAeL1fR02WWNR
         MAa9AkqMf/qkJ1eVZ5SwL1uETimpCe4GS23E2e7YW2MiqKXDREmlmUXAo2sEpBggIBN7
         a1EwMa22+5jG06UM4IOi97zVy3giDN6uw1veQrMhJHcsEE0Nj4B8qZGZILFB63IRT3E5
         YrfA==
X-Forwarded-Encrypted: i=1; AL+hErFd7ntNyT6rNAG/EQbz5gnogAoCgIO2ukAJki6FvIzHFTWRZObPwuQyyRxreAqjAjLzsv7dTg+LlA==@kvack.org
X-Gm-Message-State: AB4q+uHaYbmhlfcqyUHvFBNBa92yLJ32Ov9s2lozj4ohvNfLfk/ycDxr
	91fmC3KcXBCvIqaz6Dui2EFNlhyHnAp6VZwwsa23iVaugIC5uk5Mg+MnOPbqOiQ+3Q==
X-Gm-Gg: AZFdTZejw1f24qhQbmkQ3Lb7IK8y4pbnfmZgwsvjEh5qeRmKp3yHmH+kgBrPQDd7bo/
	r78xmLXTAJeuRgUAI77RX9G3hmDR0QbBXuuAFIAp7rJo04mIndYumMBCTGP1atnb3FiBH1fRZlP
	/IxGemOf+oP9U2VR7bsAT9J8ZACvUQlBTapK5D0VEy5yyrXyT9j1ug4+lWtrQABQmlYpHueAkN7
	JjoPxb4b3fIYa40UVRessCxxK7+5U60ZjUESN830fjt73bhc0lrqFstFCUq9fgTewE3S+tbYX53
	nDyNG3B1vBUWq2gT5UxylHmYt6a985XXTHuvmfmTgXf4F9K33WpmHOK4RskldI9AdQ9oEk6lO84
	1r5F+5M6tTrdl8Fyq7H7d3OB1HK4S+/O14OabNI9b3m2OghfuInjEpd4XVOd5emHn9TNwq0Lg1m
	Pmh2kMTjaU6glLJR2X+VMMgQt/X4RZhKfE+UwH07BLBZzqG1pgW0uPLSLt95dKXJFLq6cHO5UtP
	qXAHMwrz4ngiSSpGJ5NYH4CyKz5kjWhFC48UvtBQGAgsfgJscW2LadK6F2DHjqekgMytKcN8jv8
	eSaO8mRbAMIYJxkauAbSeGMdjMDCoiyGYB+mg0e2IlXx9LJ+Ol7lqqFeodAlFaogJSX+65EPJzT
	OZm+z4hJtn8iQqfOvV9l82UTfIYYHKJsu
X-Received: by 2002:a17:903:1a2c:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f581c84eadmr1105065ad.6.1797638223152;
        Fri, 18 Dec 2026 15:57:03 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm321506a91.6.2026.12.18.15.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:57:02 -0800 (PST)
Date: Fri, 18 Dec 2026 15:56:57 -0800
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, linux-scsi@vger.kernel.org, 
	liveupdate@lists.linux.dev, Alexander Graf <graf@amazon.com>, 
	Alex Deucher <alexander.deucher@amd.com>, Alex Williamson <alex@shazbot.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Oliver O'Halloran <oohall@gmail.com>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pasha Tatashin <tatashin@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Simona Vetter <simona@ffwll.ch>, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: Re: [PATCH v3 02/20] PCI: Add accessors for the saved configuration
 space header
Message-ID: <20261218235326.GA2113214.vipinsh@google.com>
References: <20261215215406.985352-1-dmatlack@google.com>
 <20261215215406.985352-3-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215215406.985352-3-dmatlack@google.com>
X-Rspamd-Queue-Id: E81C4A000E
X-Stat-Signature: nkuc9cbsnrseydtntok45am9qnhwddcm
X-Rspam-User:
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797638224-731665
X-HE-Meta: U2FsdGVkX1/cadFUPxqdwcscrsoLcbp0qkREzUC4bIvjb0zcconezc9DFrvm8TTwRlk8HVVxP7wpoahp9zN+xEpWvcVR5GjlypFqiqSrEYu7uCssS/oeGdavuZxqxWQ/7uOiqnGhri0h45sR9s1UICePqHg8qzBDYzCk8E8VSUs1Bg+7+PXR+pNRE+E9F0f3vn+QYerbevXFuR7MVLvr3h57jRq+8UjXdnLBlWe4zdNyFuTU5LUabVbBCK5no2qfB2SYETCSwxP5UJyaYDoREaegR31jodcbtTjiEl0f7hhVS8v/TROhOvM17GxFg/I/6S+JeSM4pkKP2H/KzPrsqZmM+RS1ht4yeu8kUdKmxSxJiXQMH8rX06VnTAh8kQ7zKZ+YY+VtAZjBB91xGry9q8RmlAyBjL2c7AKv/eFsM1g7/Ffeo+G9LM/NcwyrhVXPxzqCmc/lWRLCRG3qGSmj+BKiAxCKj2LNJLNm6nyPqc+TuPaMEq/XZa3qGyxsA+kh2UpikKbg/y1FkLJDyVPDqYuSqnb+jW/H0UhcK7i7XHT+RWVfkBP2JSoNqrtvnehhIIRLomzPgcXcKFAQO/8OunfLdB3cty7rRYv8Hv03T21rfkZH7/A47W5w7t3Lq5Z6dYt1oz6TfYKWkZ7GiWT65ke7XdXSWE5/Zxg83CWq5O/Qz2JxmkgdgC5mio+ghU//pN1EGhG4BgjFcvW9exFBBODG9e2m4xn5FGq/PjgwUU1q68+j5ue6O1TLnkuVudQS4r2ROaZo/zag1J2VViNDZydsINQPcCgHAd/e7VQtKGyIR+eA+SnsqyYWbN2P9JRNTtvbfovO19/bwoF0vEKNs8Mo70wa2m4c5KQ8JvZ2R4nPPw5NZK2UGD/3Kz6pXkqqmvxtYe0PmoRgrTRtDaZo844p8IG8iQmtKNV+ngjK+zaK8wQ32jD60svzik2KiBHaP1lzlWxOxbHpMUFy630
 /kbVGPP4
 OL2OS/B7iwvHGZ1exAqEai/HF2eZciOW3koCzR5BlT+J4RKsvldS7FnVW+rS+v7mAbcvUi5IqojMxxrrWv/pUZ1EME+JNG3V41deW6rKJSAtJyS5yrCOWNW8W8mVwJ5z9pMPNhuDTm0qVSLD5I8zozKjVCPhLJxKDEfLxIzoTsOO1wNmuFduys5H3G6iFvmHdAT9AYY9uTiy2MSw3Q/JtNphE9prcPH6VkfdEUHfChsYibM/kCA9VvIdgZ494IkmzycE9C9nW3bQ8ZSg1lf6ztwAOS1hvPVKCY2yMO27NvDt3OuWWNiDTn0KovWCJjjN5EDysNnSBJvA6L0SxSqaxTQHePFfKXsetjPRd4Vf69GY+7XbOTP70gdiOMJHEBwv5FP0RCucgPABUXA9n6Ic9H1qmU4ZX52naGk/sAOpN7jhSEycevoj7sdgFiw54lWcXh1J/Dr04FKNwmmmtheygIitNylRQXD0R5/rvkQLteWkZz/QqykNrbY5Z10qIjSvDdJIvsQXNqrujseAeOLAmSo5j3NqUomMItK6P+ObusyCS2TsL0cNH+rxQQcg4ASB8r6Rl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:53:48PM +0000, David Matlack wrote:
> Add pci_saved_config_get_dword() and pci_saved_config_set_dword() to read
> and change the configuration space header that pci_save_state() saved,
> and use pci_saved_config_set_dword() in pci_std_update_resource() instead
> of writing pci_dev.saved_config_space[] directly.
> 
> The PCI core is about to change how it stores a device's saved
> configuration space, so code outside the PCI core must stop accessing
> saved_config_space[] directly. Export pci_saved_config_get_dword() for
> amdgpu, which writes the saved header back by hand after a reset.
> pci_saved_config_set_dword() is only needed inside the PCI core.
> 
> For now, both accept only DWORD-aligned offsets within the header and
> are backed by saved_config_space[].
> 
> No functional change intended.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  drivers/pci/Makefile       |  3 +-
>  drivers/pci/pci.h          |  2 ++
>  drivers/pci/saved-config.c | 56 ++++++++++++++++++++++++++++++++++++++
>  drivers/pci/setup-res.c    |  4 +--
>  include/linux/pci.h        |  1 +
>  5 files changed, 63 insertions(+), 3 deletions(-)
>  create mode 100644 drivers/pci/saved-config.c
> 
> diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
> index e8d003cb6757..55a32db2566f 100644
> --- a/drivers/pci/Makefile
> +++ b/drivers/pci/Makefile
> @@ -5,7 +5,8 @@
>  obj-$(CONFIG_PCI)		+= access.o bus.o probe.o host-bridge.o \
>  				   remove.o pci.o pci-driver.o search.o \
>  				   rebar.o rom.o setup-res.o irq.o vpd.o \
> -				   setup-bus.o vc.o mmap.o devres.o
> +				   setup-bus.o vc.o mmap.o devres.o \
> +				   saved-config.o
>  
>  obj-$(CONFIG_PCI)		+= msi/
>  obj-$(CONFIG_PCI)		+= pcie/
> diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
> index 8fc4b18738bf..f703a00a3e41 100644
> --- a/drivers/pci/pci.h
> +++ b/drivers/pci/pci.h
> @@ -267,6 +267,8 @@ struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
>  struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
>  						   u16 cap);
>  
> +void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val);
> +
>  #define PCI_PM_D2_DELAY         200	/* usec; see PCIe r4.0, sec 5.9.1 */
>  #define PCI_PM_D3HOT_WAIT       10	/* msec */
>  #define PCI_PM_D3COLD_WAIT      100	/* msec */
> diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
> new file mode 100644
> index 000000000000..8c0addc496c4
> --- /dev/null
> +++ b/drivers/pci/saved-config.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Saved configuration space.
> + *
> + * pci_save_state() saves a device's configuration space header, and
> + * pci_restore_state() writes it back. Code that needs to read or change the
> + * saved values in between uses the accessors below, so that it does not
> + * depend on how the PCI core stores them.
> + */
> +
> +#include <linux/pci.h>
> +
> +#include "pci.h"
> +
> +static bool pci_saved_config_valid_off(unsigned int off)
> +{
> +	return !WARN_ON_ONCE(off >= PCI_STD_HEADER_SIZEOF ||
> +			     !IS_ALIGNED(off, sizeof(u32)));
> +}
> +

Nit: the triple negation 

 if (!pci_saved_config_valid_off()) -> !WARN_ON_ONCE(...|| !IS_ALIGNED(...)))

is a bit hard to read. Also, hiding WARN_ON_ONCE() inside the helper
shares a single once-latch between get and set.

Making pci_saved_config_valid_off() a positive check 

  (off < PCI_STD_HEADER_SIZEOF && IS_ALIGNED(off, sizeof(u32)))

and calling WARN_ON_ONCE(!pci_saved_config_valid_off(off)) at the two
call sites would be easier to follow.

Also +1 on Sashiko's note to include <linux/export.h> for
EXPORT_SYMBOL_GPL().

Reviewed-by: Vipin Sharma <vipinsh@google.com>

