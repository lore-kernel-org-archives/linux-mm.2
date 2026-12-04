Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A52B7606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8iJeLoI
Received: by kanga.kvack.org (Postfix)
	id C28696B05BD; Fri,  4 Dec 2026 06:36:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFEF06B05BE; Fri,  4 Dec 2026 06:36:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B14EE6B05BF; Fri,  4 Dec 2026 06:36:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 820796B05BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:36:38 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6B8B7A7BF7
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:36:37 +0000 (UTC)
X-FDA: 85506098034.10.C063026
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id C01962000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:36:35 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h8iJeLoI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796384195;
	b=wJ0T3Fswnk0qG157dq4AJtwr9PVGbSLWDoG/1GEAwPtXboCCDtG090iG1YNi48xh9fg98F
	92nVh1a9gzmhbQJyXqEyxUpin2B9/AbzVUQVqH5tlZfQOhRdoL141xOzGPdZ1eKvsBzTwP
	o8fxxJgwRsAA40wyzm5M6WMqxLVhwRU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796384195;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nGtBgJZoMhlxEA2pqwl/Wouar6LWasZ032PF2gdoI1g=;
	b=TqdZkSxb/yIQPBHDfbSIC2kC5+hwn0+y+f3BJWxN0hdnwR0j2wqjUIPdGgeiLYYSUctVtD
	f1whcH+damd0FyBTPYQwZGKMH7KRhsUMJQXzKfDY4LxlGefUKCHRsahPPA2WnBWyc0UJMS
	XdeKC+6yxQar2vXuSVJIMd0lmr7pGhw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h8iJeLoI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5B6A621E9;
	Fri,  4 Dec 2026 11:36:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18E91F000CE;
	Fri,  4 Dec 2026 11:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384194;
	bh=nGtBgJZoMhlxEA2pqwl/Wouar6LWasZ032PF2gdoI1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h8iJeLoIzqxiluxS+rMJ/aeMx8NPRb4yhnTitOo4t4by9+H3LNimHGAb3xNahkWYM
	 pUbwndCfy7P42g0LZy/mTHsEv2N5h7uUf/gWFazKB3kyK0FbLhCZyQLjsHgLQHydBF
	 gaJP0YoyxG2EJ3nvpSgVgQm094Q9/iuXWVc0xBcaXRy4Nq4+e+ZDhhjprnsIukD4jd
	 J5d+8/2zAefJMG2vl84vf+6cYGIZzXO6fhRW2UgzwajEUV4dZ5ZW6C5qyDeiyPbCPj
	 TI+Fkypni3XUF0i0aC9OKHFN0UpiKOG4gQgTBZADpYMXKWSOQd3H4yTZ8tRxL8w5x8
	 Y2zH/aj+OyaEg==
Message-ID: <sashiko-outbox-249696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem=
 in confidential guests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pankaj Gupta" <pankaj.gupta@amd.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, rdunlap@infradead.org
Cc: "Arnd Bergmann" <arnd@arndb.de>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>, "Tom Lendacky" <thomas.lendacky@amd.com>, "Ard
 Biesheuvel" <ardb@kernel.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "Mike Rapoport" <rppt@kernel.org>, linux-mm@kvack.org, linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com, "Ethan
 Nelson-Moore" <enelsonmoore@gmail.com>, "Karl Mehltretter" <kmehltretter@gmail.com>
In-Reply-To: <20261203113547.250526-1-pankaj.gupta@amd.com>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 11:36:32 +0000
X-Stat-Signature: bh3gpr5nzf6kxorq6dxuyr9ifruj4p9i
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C01962000E
X-HE-Tag: 1796384195-99387
X-HE-Meta: U2FsdGVkX1+jODVxY3hRsKMWecJP/4m87+CHQn+OGW6NN89XPlmHWdLbmCKVnsM/k0SoBFDgltLTZMT3W9EUl3UTtZKd2vUR1wUE/sD0QaLCiSZTJh0VimPmCnB2kswuTEBbeyqt0yiABgKjKLbDCJwbwKyjrOI6KZggxWQOW0EKXmbt4dEund7zKBJ/k8M11NulxO1FcQJtRqL5gIq+VFH0R5Vvw3Q5qaCC20jZ9aGeetxnvOlYhKb7Awn6BKV3zWoglaL8uA5wygc/4PKN8jzIxFs+Gdsz0VcnuZE+1jjrFTu+rsXYb5Dv0u1fKVeba7q0VofPFcawRz2TgnUJ19+RsWLsCsn4srLtaiqR1fR9aexACBHOsuhJ0QBdS7XOtV5QaDhjLUH+wG9FKMcfoR3YuCUK9+0p1lJ+N40S9SxXFB1BCV4iDR1X67GwPt0PLBZC4Tn1iWL9c2/la0cJJEucVxzjmEkNsWiZAfOPjq0xeI4DU+9ERZPywDBSYfEcV/he8zTumakF8o537Fa9U8wYmxX3Edfc6wl2NcyI5ogMfwh6O6ImNbgise9I3xhsxxjrRKD3Ztodmku6jqbMip+VUamofy5k42omIOoniB5aa1NosR8h7ZOlxSP/L9eA43TqrNh9SOXjWP46FPWBz/FtG8V6DZ5vP5V/P8OkL7WS70/zKPk9n+IE3IVCsVC/RoJuuLrcU8Eke0Al5379H2guWZoE+sxdheqI2+uuZXLMjZX25Ui101OzlrLZ1Ocvt5xeiBib/dMb/EmUY+qZYUPIVG9LWmP1jqUGi/rMCLFI6uo7EG8dTKWYr63Eoo88Tw/oZ9CwR9kbnt3B6t/YpGr6kKyFc6RwtJ3+0EqZEdDVPwuO0kD6QJv0/GjbryYZgy7Fh3a1lJfAAU/IR7/m5xlPCtiNqbpnaVi2CUKUYny/qheQQUBBfnj/BBxD2aB88VFHdONAsOyq1Rc+I41
 894vYdDJ
 pLBiMfbAvf9uKRyCs8o9e6keE+nh6BVVdxsxW1yIFZ6JK4/pZiDxohIpUDE/Gxu3RksIPzaUUZVpdahH2SJMSFGbQH93Hjui+ExCuwJJZOEkt11L/l83PL2h+wxYBPv8DDvRiajtofq1TnX5zRGuPAONQuWwzKV03oHzQEG1/r32MHhGFRGo33Hl/6tTcVDd7ZUzP4X55wDDdnlq+3M2dLXiyzP/WNIYsOgaNz4YqjSM3XoTt3j/LAyq55Hu6FstyqlRU4Oas4kwG7Bm0aQcV1FXQg8azlrHPdIa0YeTX45AOnKqPcP1809djh8ZBXAH+FemmMI81nH6dQpOa0PUd5BcqY/Jctd5zx2d8y5OIZjKae9X9iMP2ZVTKYFlSeLDDmE0cnLm/4FJvnUghXH9r37Ofv1yOpTFnuF6puBoSzgOAjAjyexPbLOHn+UAYT8DdEkB4tgPqxVXYk1fPrECAEwEKWhIHzZ4uYIOBZo6KX6PiqO2FaE5XlRLdy3zWJJZ1qCjclRffuyEu3ltGLAQaKQ+OVs4GuWB1HGd1fVhquMkBejjINmnLgFXon21xTj1h9MgzI7cg5FVoECrKkJ4Pb1hILW0HmBvZzgTuxkjmiBNn7LYez8uwLo/HlsLK4x17vKov+dB0SD7x0x6aCTWTW7kO8fotCb5nhVKSgYkBgO1dJOVTZDxGzBR662QsclS1PVS/ZCApa3BKgf0E7yYykFfXpFIvDYJK1kiJ6sLThT6PLtQWakgt+F84eRJd8TzxdrT/U7mjr1v6HeqNJGSHdg3nJb+ZmxJwKu4Kr9lXS+8V/Idnyv1ZK1+PwA/fq+QZ525q5tG5j9lYphEEIMDHZsi4pY3+Nl1bqHnZ94ETxl3eIH6/Xi9niVR7ZOumUZoei9/xx1zQlDBq+hipPG+BkMpegYRK6IcCtNBZF/vmR2f3re6XgtFxCzfTnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] Documentation: memmap=3D best-effort warning omits hole-creating
  variants
- [Low] Documentation: commit subject mentions confidential guests
  absent from diff
--

commit 375ba6787248885f8395ae9c50ef874b593daa3b
Author: Pankaj Gupta <pankaj.gupta@amd.com>

Documentation: kernel-parameters: memmap=3D and mem=3D in confidential gues=
ts

This commit documents in Documentation/admin-guide/kernel-parameters.txt
that the mem=3D and memmap=3D boot parameters are best effort and may break
consistency among platform firmware memory descriptions.

Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@inte=
l.com/

> Documentation: kernel-parameters: memmap=3D and mem=3D in confidential gu=
ests

[Severity: Low]
Should the commit subject be updated to match the generalized change?
The documentation text no longer mentions confidential guests, so a
subject stating that mem=3D and memmap=3D are best effort would better match
the diff while keeping confidential guests in the body as motivation.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index dce9b8f3ae980..9636e662fed1f 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt

[ ... ]

> @@ -3971,6 +3975,10 @@ Kernel parameters
>  			Example:
>  				memmap=3D100M@2G,100M#3G,1G!1024G
> =20
> +			This option is best effort and may break the mutual
> +			consistency of the various memory descriptions provided
> +			by the platform firmware.
> +
>  	memmap=3Dnn[KMG]#ss[KMG]
>  			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
>  			Region of memory to be marked is from ss to ss+nn.

[Severity: Low]
Does this note miss the hole-creating memmap=3D variants?

The wording says "This option" and sits only under memmap=3Dnn[KMG]@ss[KMG],
which adds RAM.  The hole-creating forms like memmap=3Dnn[KMG]$ss[KMG] (and
the #, !, and % entries) have no warning or cross-reference back here, so
users configuring those variants will miss the caveat.

Rewording this to apply to all memmap=3D forms and cross-referencing it from
the other entries (as memmap=3Dexactmap does) would ensure all variants are
covered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203113547.2505=
26-1-pankaj.gupta@amd.com?part=3D1

