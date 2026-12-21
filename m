Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A43DF606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9QLWWKc
Received: by kanga.kvack.org (Postfix)
	id 7AB626B05B5; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75B916B05B6; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 623F46B05B7; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 31DA16B05B5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:36:01 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 1634FC13B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:59 +0000 (UTC)
X-FDA: 85569298038.04.3F82F29
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5892A20006
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:57 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M9QLWWKc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797888957;
	b=LsnQijh6sWf05jeiUS0WP72Nfc52XUrOWj/MTF/Us4vJRUYfWXuwfrsL/ZfMtc0cLxQyTA
	hZVAaoexqmGvJzTpMRVkyPt0eoTWHZH4heSS1wvG++xRxfBtKZPx778fWp8OT5nMpUD8W8
	8dMzPJtnBY6ntHn7bRXIjzMKeZ272Os=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797888957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1so4Ytan77JbmOuoV4iMzPHoQld1I95dECtzbrGnq5I=;
	b=AhXcPt2KfQFM5AauI8cNwpu6EijVgGgIcc9O7suDZYWg8Y9wy8HHwAa7gsQKi7HGS6FyrJ
	9HrIlm2l+AIq/DSU8sTRqTxN/E/R1tfaxrB7Fi9jocmosTpa4sXHdwu5Bo+Bi0yCAApkFK
	Hw0b6LsVYCuHayUZyHjmzI6sST0yc6A=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M9QLWWKc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E38BF61B7C;
	Mon, 21 Dec 2026 21:35:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91BD81F008B4;
	Mon, 21 Dec 2026 21:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888956;
	bh=1so4Ytan77JbmOuoV4iMzPHoQld1I95dECtzbrGnq5I=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=M9QLWWKcTILD5emq5Auoo3fy6m22zTQah0xg6o28sjASEluth11T55tm8Jq6v9F8z
	 Lgaz6Lxq4HP7A4PXMhwv6GU2gpzM7Vztb1WmakdBieeJgCYf2IUBjFufsVfsoPoycF
	 WXUipI4+TeZWzGLaY0zss9pDhiM095KLFHDG363nASpT2yVvb/weJmZ/PtUv5qOenA
	 445hA0ZZMEi7mxO625YSeSepUOJgLtLespq2GTcPaI/mPNnedIvFVCFbIb2eHHL3Nt
	 Oq00T54B7L3nlF65pgpS+1eBwdvSaKXgz0ksRjl6E2BoiOyLVg0vrI/JvJfDfejMEa
	 sxttLgbwJxUCg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/8] kho: expose handover status in sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <de00cdeb8932174206b803cdffffc7f0ca536696.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894484.2551658.13591868302091065676.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9233; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=YG1OfPkrHOaSBQg9wzIkPuJTDQbYQPmDjWoKlA72kZ4=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu0wElbMmxab+hlB9mj+12GkAVTOWNieiUPJ
 xww24ebNrKJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtAAKCRC7dyhM23N6
 3rR4EACuVYRUnOdtpIIVDs0AVddWy+aSW1pwjZ0U8IMTNy3RUP0YkgAevm+MXCqXOx9apm7Gl6B
 NoWE4cYA29tyMBnlh3G+zy+3XgjKPa4ar4+U5Cb++0U/VaBMNCdBklvNRr9fhY5vT1eCxmVL0Ov
 wh4AbbBCERK8P1XJMdvWKco5/pGyC09BO3+uXyZ1Y6vyNzx/47iOO7yQJkodND7Ct2bYzpIUdVg
 ShUktSt5ikPsLr4Xx+RrkjPAHbPip+UNW5xwWSTgbur3/6uzXPjyv3y4Dp0R+DUszoG34aifqwv
 njFIDbfJPl0dGczTiy4EJf446XStFlgX4WL60iVSVnSkyc/dlkxEimlu51mQCncpob9EmIQVHUr
 iUtiMur/VEeo/osVRFjk8YSsrfKQCqxmiE+QHH1VWPJ1sQaC9SCejIJBifiaRW2Hn4bFT1hczmm
 yoXND+y5qwwwcYLaTIzDxYn1MOMego6NG7Gc2HJkbHqHhrOKS1efZ7EL/G7bQ3S8xNAVEqmo3ZF
 r55iPE+h3Vh2jFmMBF9J0MZu0a1bmciR2gDUU9k74auUTYRtES6YP6uM5TxpNGLIqALAS1cuUem
 EsNm32gE/cTD/5uwwsmmPDjO57aGRhXVCkJGl4gP4b0ngx9uzcUmy3ezm+csYSmrAYU41/lboVG
 stRWIai+r/wpt+w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5892A20006
X-Stat-Signature: twjnkujqm51raksfxq4eugtaxcbk47sq
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797888957-968240
X-HE-Meta: U2FsdGVkX18RgCCAjOCzVcMTnNkdhPwdFYYFaxFDkmhTNnQw/fY3FbsJEvUybcnhcg7wg6X93pnBH9Zt/iUtz9ArTok2bSWera/NJbjfZtniESc1dtDoHePwZQsaFtO8YhUzbGxZXhzYJ6vM5/hSyLeFiO7gq/UPjnXSlDf5EiLwPTC/xU+iMWg9qvGLlDVoSIFMMm6KSnnrJNhjM1h+YMAghTMoAnQDcdSOdGTYC8AtsqJe/A2z0Xn5ETNJ7cLSno/EfHm+xYvFRAbFRoHTzvUXluDJDV4aixx0iBkvhVDDqBb9nyHY9ZQEQ2JTl+SkECVqboUmd0sfQPpRkt1JcsxlCFDxQqyZXRnNaDeVUT31l0Wojyl8evUWUSuube0GQcatIaRYfPGKOEegqX6oL5LmhYz/KHgI4iM5QHaWqLJCoE0zWyFr6tgtK3OgwYGgJbLs1v4h+SUVomeNXCi4NZ+olfmR19yyJNlLoLslyuBzFM0U6f9YG/SKB3mmPej3eK5z43jxjIYkg07yseZsTI5Xhb6QDyvQSRg2kc6XbLxApSSi90X3a8ShgljGkZwLL9MoZ2YyYiVMeDcHhNI/n7Y/7ohttBg4XbyFEbz9bczLlf+w4oLkSYuRUp/jYDJqtk5PbWWeQ/iamQoytMctSbBcrsF+ApJdWQ4rvqvdnAawdkqcQYqXal3GMlz2S8l+8CGxGoTeOFo/96LclsZqoiVQta+2AR+8+u8R7tSJBcSiNt/xmUK88mycfcUq8K1GL5yrfUVDKpnCDFesDVUV+Thw1Zi4P3MzgBywyGOPMaTvoHXYV8NIx+oTCK9B+VeBeehtWTj8lyrd/W9IFxOos128EJI+Ie0cHz8WoJkEGeXtSyuvV0za5pa6ybuBzLWqUm6bNw2LPIdbywDhoe6GT8OT/IpVuqB86HDpKfLD9XC1juyL7C0MqxfP/NRpMbFkSi14UK3D6cmpv/myMj0
 q4TFAVYg
 VJz6EZpguWQIf2k08Ez79i5DF2GjnOx03AFXcBJDCmDLf0MGCm/v5/vQxawqfxRQ1uNcnEqzOCQ/pG0nryr3IyWBQ3PVxpG/Kq9v5BCDspCBOeaHAWM8+x2BHGsukDPz+Ma4dyvEmH5Yttkl/oMZbumBfHLU+r7dHBoeofyl44guztdOLleM0wGhYbEj6KdukOwcnM9jf4vUi2cFeQXUnGrYurTiJvjWANixGINyAMRqDN+dC6dQvfBmexlbDE9PcIIxjNv8/+ZQ6EKaZ1kcmuFPubrbhkxSc4/Mu4GJMzUuotAdpe3K0YCSvf4DS4TOIxKKQ9v5ZwBLhVtHxnRoginNEQWdoJNej3Banb9DbwZur7V06S966GxMBx3iQEm1mdMlzkXqD6R7Fvs+nfEYhKxhOMQnnI2Hd7DiLeJoerWlBlT86SGTRKAK3/CYfJTlpvR4Z+EjiNUjdRtzB6UDyFLbgHKyFZ01A5ZT+peUhNsI5yjnGcJJ3XLiUQYg7reoaBYP0Dfu6T8jnVvOrr+ke9bueeIjytzhKVhzkZVDPKp+sSeHs8YeT+z1VGm0sfwxYHsxXefPu+PmGukU=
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
> handover and completed the preserved memory map walk. LUO reports the
> outcome of restoring sessions separately.
> 
> The state starts as "none". kho_populate() sets it to "failed" as soon
> as it is called, and kho_memory_init() only sets it to "revived" once
> the preserved memory has been reserved, so the error paths in between
> don't need to touch it.
> 
> KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
> file, kho_sysfs.c. It is set up separately from kho_init(), because
> kho_init() returns early when KHO is disabled, and a rejected handover
> still needs to be reported then.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho    | 11 ++++
>  .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
>  Documentation/admin-guide/mm/kho.rst          |  8 +++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  3 +-
>  kernel/liveupdate/kho_core.c                  | 16 ++++++
>  kernel/liveupdate/kho_internal.h              |  8 +++
>  kernel/liveupdate/kho_sysfs.c                 | 54 +++++++++++++++++++
>  8 files changed, 103 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
>  create mode 100644 kernel/liveupdate/kho_sysfs.c
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> new file mode 100644
> index 000000000000..f485c8fd994a
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,11 @@
> +What:		/sys/kernel/kho/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of the incoming KHO handover:
> +
> +		"none"     No handover was passed to this kernel.
> +		"revived"  The kernel accepted the handover and completed
> +		           the walk of its preserved memory map.

Sounds like we are spilling some implementation details, perhaps:

        - "revived": The kernel accepted the handover and reserved
          the preserved memory


> +		"failed"   The kernel rejected the handover.

Same htmldocs indentation issue as patch 2

> +Users:		system monitoring
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 1f9facc38bd8..886e8a8e155c 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -19,6 +19,9 @@ Description:	read only
>  		"deserialized"  The sessions can be retrieved.
>  		"failed"        Deserialization failed. Opening
>  		                /dev/liveupdate returns -EIO.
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
> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index 1db58ff72bfb..39e51344a373 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -2,7 +2,8 @@
>  
>  kho-y :=								\
>  		kho_core.o					\
> -		kho_block.o
> +		kho_block.o					\
> +		kho_sysfs.o

kho-$(CONFIG_SYSFS) += kho_sysfs.o

>  
>  kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
>  
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 22e4d11052cc..064ad54c8e91 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -102,11 +102,13 @@ struct kho_in {
>  	phys_addr_t bootmem_phys;
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
> +	enum kho_incoming_state state;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };
>  
>  static struct kho_in kho_in = {
> +	.state = KHO_INCOMING_NONE,
>  };
>  
>  static const void *kho_get_fdt(void)
> @@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
>  	return err;
>  }
>  
> +enum kho_incoming_state kho_in_state(void)
> +{
> +	return kho_in.state;
> +}
> +
>  static void __init kho_in_kexec_metadata(void)
>  {
>  	struct kho_kexec_metadata *metadata;
> @@ -2037,6 +2044,9 @@ void __init kho_memory_init(void)
>  
>  	if (is_kho_boot()) {
>  		kho_mem_retrieve();
> +		/* kho_mem_retrieve() drops the handover if it fails */
> +		if (is_kho_boot())
> +			kho_in.state = KHO_INCOMING_REVIVED;
>  		return;
>  	}
>  
> @@ -2058,6 +2068,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  	bool populated = false;
>  	int err;
>  
> +	/*
> +	 * A handover was passed, so report it as failed until
> +	 * kho_memory_init() has reserved the preserved memory.
> +	 */
> +	kho_in.state = KHO_INCOMING_FAILED;

We also have: early_init_dt_check_kho() and add_kho() that can fail and 
leave state as "none", we should add a helper to set failed states there 
as well.

> +
>  	/* Validate the input FDT */
>  	fdt = early_memremap(fdt_phys, fdt_len);
>  	if (!fdt) {
> diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
> index 5c3cc7ad784b..e0eec4260d4d 100644
> --- a/kernel/liveupdate/kho_internal.h
> +++ b/kernel/liveupdate/kho_internal.h
> @@ -22,6 +22,14 @@ struct kho_debugfs {};
>  extern struct kho_bootmem *kho_bootmem;
>  extern unsigned int kho_bootmem_cnt;
>  
> +enum kho_incoming_state {
> +	KHO_INCOMING_NONE,
> +	KHO_INCOMING_REVIVED,
> +	KHO_INCOMING_FAILED,
> +};
> +
> +enum kho_incoming_state kho_in_state(void);
> +
>  #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
>  void kho_debugfs_init(void);
>  void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
> diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
> new file mode 100644
> index 000000000000..8b9a70f171af
> --- /dev/null
> +++ b/kernel/liveupdate/kho_sysfs.c
> @@ -0,0 +1,54 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * kho_sysfs.c - kexec handover sysfs interfaces
> + */
> +
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/sysfs.h>
> +#include "kho_internal.h"

Nit: IWYU, please include <linux/errno.h> for -ENOMEM.

> +
> +static const char * const kho_incoming_state_names[] = {
> +	[KHO_INCOMING_NONE]	= "none",
> +	[KHO_INCOMING_REVIVED]	= "revived",
> +	[KHO_INCOMING_FAILED]	= "failed",
> +};
> +
> +static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
> +			  char *buf)
> +{
> +	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
> +}
> +static struct kobj_attribute state_attr = __ATTR_RO(state);
> +
> +static struct attribute *incoming_attrs[] = {
> +	&state_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_group = {
> +	.name	= "incoming",
> +	.attrs	= incoming_attrs,
> +};
> +
> +/*
> + * Set up separately from kho_init(), because kho_init() returns early
> + * when KHO is disabled, and a rejected handover still needs to be
> + * reported then.
> + */
> +static int __init kho_sysfs_init(void)
> +{
> +	struct kobject *kho_kobj;
> +	int err;
> +
> +	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
> +	if (!kho_kobj)
> +		return -ENOMEM;
> +
> +	err = sysfs_create_group(kho_kobj, &incoming_group);
> +	if (err)
> +		kobject_put(kho_kobj);
> +
> +	return err;
> +}
> +late_initcall(kho_sysfs_init);

I would call from kho_init().

-- 
Pasha


