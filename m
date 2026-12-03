Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A8C5606A680
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjE23RSd
Received: by kanga.kvack.org (Postfix)
	id 183566B05B6; Thu,  3 Dec 2026 08:40:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15BB86B05B7; Thu,  3 Dec 2026 08:40:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 098696B05B8; Thu,  3 Dec 2026 08:40:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DE9F06B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:40:43 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D27EB1A068B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:40:41 +0000 (UTC)
X-FDA: 85502781882.14.F70FA7E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 3B2FC160008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:40:40 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WjE23RSd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305240;
	b=rovi8Gbsm4nt0KldkskttrTjNlbNzQmN+C50waRUi33O04BLNEDFGTBLMfwvyy629BWIO4
	PlyvTdy2xyLST5EIV/fmm3S8L4gvD8koa01JWHqe5FirmLyD3Wnh4EmX9MhsCrbJedfgCy
	7djCzx29YcfTP6iRUAhmIB4qhM46pgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305240;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n0y6V1MmnVusAFACdstj5d+CgJEpAIAtlI3N9KG+zUc=;
	b=U0ptFOoOm41igUgHrSDHXkiRPBon60bezYR0k8/za9Gscwvdt0NLcnXa7oOduXED5mAV1S
	jlPK3RKwVI8PDVAVQnEvJ4XAWKtdwVjDCSvjmwMStek56vTJPvqElccuKdF708bovA1VYx
	v32L4jAl6/h2gv6B5RzJgrC7yVaaoxA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WjE23RSd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5BD862947;
	Thu,  3 Dec 2026 13:40:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54F81F0089A;
	Thu,  3 Dec 2026 13:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305239;
	bh=n0y6V1MmnVusAFACdstj5d+CgJEpAIAtlI3N9KG+zUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WjE23RSdun1I/d1W9l1jz9yWrzMvRCfGAt73Ym4HIieeGkAKpafHq7J4PTeWu2JCV
	 Cx4+fpIieK3dQKTDSJWZEEQT4vqF11BBMsNuWxQ5OWbZ3KiLZX9hO8K1JptXrqaBKI
	 k8mNy9vUhPv38nXHljU5gHgQqWCgPGhI22l/ma1Vq+UG3HExQizvcayXD6A2MtwHCS
	 Vc/vr+zWj846wg/WejcsltTvAKG1jWeA8vmqZm/AWjmhGfXQ6VKZXI2N5j6wyqOPLt
	 s9KtK5INN7fheoKD1UA+dqS4jvUF0w7kXX/w49t5E2mwFOj0Mc9qfFhTrz6Nj7Pirw
	 JDJkI3M0IFKDA==
Date: Thu, 3 Dec 2026 15:40:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pankaj Gupta <pankaj.gupta@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, rdunlap@infradead.org,
	linux-doc@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Ard Biesheuvel <ardb@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-efi@vger.kernel.org, Pankaj.gupta.linux@gmail.com,
	Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>
Subject: Re: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
Message-ID: <axFxTGjnrzmpWVLx@kernel.org>
References: <20261203113547.250526-1-pankaj.gupta@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203113547.250526-1-pankaj.gupta@amd.com>
X-Rspamd-Queue-Id: 3B2FC160008
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: pdu7fo5iga6sjd99thtiuc3g66b1yagh
X-HE-Tag: 1796305240-532886
X-HE-Meta: U2FsdGVkX1+OLXiiPlEI/h6G2XjT26E1hxVNrTIEZan3qnwOO/YZj80ecFs0L3Pf7t2ttENhMa04QEUEYKPOBrOoQJ3oPonwAJ0wnBW/u/oXSopb+hZabw8WqtkHN+5uNmo+qbKgviJlEkh0SPRQ/AeYIco/TPZVFB7dsNN6jOG8ATEywoG6B0s9I1yBhPEAO0WyjINprFN49XBl+/ZUPDzRhV2pqNVXlSzvV+soF1se1Gvf5qH/96063/y9e3pYZfP/cmvndb6hOJIxwUke8jTY3yLmORMJBka2XzrUvoUvXUJ5hh+WFQGp96ezvqIU3FfZ/rqqcGLxICwZVPxMCTW0Ioh7zD4S2Zc2FwnVHTIwCfZi8skEfg1ZPMoFwZtMj7ABCYwskIHgxlmww3E0enjRjrvjcj5EA+xiudbehl9DAoY+Cv+TOlcPshSTVvpgmihO4NJfrZ6DQLdkNQ6bOHiaqi1vWjsT6qYnM5yZdb/0seTPVNMTuRJtGM50HEJhfKmjhaW9e9zAQoKuLtqNydtZnNGa1DAjEx5dfdFpDo52reDLxpluXBhRb0ZvEy4r2R+p3Y76az6MjRZYij+CDQT5Ek5EC17+TXZ4VKWBgrhjJnFsIEJ5daFyMuTnzeHzZIlNbP0LkOuI+/Jc0PiWo2PvV0ihK/nlpL8d7RUn09Sf3PJnqVOoKAJfSOIZe2LYFAhoiM+shpJOkLWCVi/0sUjFnK6FCK4UsGc7w9YgZ7wZndpN06k32CfaQju76Vht/3qYV/vEEQAkxkAWv7vehdcJQzVZY8alhE7wUKxDvdgTC4DYKWGjziJHng/+yIZJtNu/GsvdDFTunOsBevdjree7GwYjcb34ORT7whLcwKumN9oy3nfy+6IMF9UGdlcOgBnRJ12DNz+03b9PMF2Yo1EqDLjWS4L5BIfxu2YhcwgrnoiEsQC57TzXVirF6h8VN+tOlADsOA+HEgfPFtk
 M3Bu++lv
 HtGSWFjXRUpwYeJe3VZ9R07dFZvZsNhofHklTLIXdz4/+tXXXfeYZ4Xk9gktPxMDhTDpw794VHqsjDqnTGokoX+ZJHG0Ofrm3xLqD56N7Ia715y8QO4FPv5CYeSrBWChPLCdgyRip8a9Zci5wL1hSd4TC3KD+bH4O+Ijcynr7PbUN8skiornZ7U+TdM8K4KukQGm82j0efe3VktymFI0H9MQjZTAMT2cfF+374tzSVqHRjRXonLmCZ/idgSS0RM+2UZ9KY1dhSZQm0v+7oj3G8KpGUuc6gple/e/kCBBXNXJyyO8hI66/55lvyBOPj6XqIffli4L+io4o8D3JPyuG6gzQT+6siZg8Ct2ZXiEC2DS2W85vSSuhLXs8MlcGlKwJH2kL3nie+Mo9g1fuvgJ0olNUvt2XEcqRSlGP/JZ/g/lyBPqwZklpjirc22LmGFIql7RgGS+id/P5E8o+FUBXtNqxSi3eQNNx0K3XyaY8hGzUUXaHq18p8vmGrFrtT/fghlVMvVyb6t39+U8E8mZWE8eTBDihmQvZ53HxieYIRQuW3HcJ9V1ORW0mgDZfVQHeARrDVk6hqiEnlkr4/MLXzDdla6SBV01LS8quQceP0L9V0pBHn9A+EnEq+A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:35:47AM -0600, Pankaj Gupta wrote:
> In a confidential guest (SEV-SNP, TDX) the EFI stub builds the unaccepted
> memory bitmap before the command line is parsed. memmap= and mem= edit
> the E820 table only afterwards, so the two no longer match.
> 
> accept_memory() accepts whole units (2 MiB on x86). On SEV-SNP this can
> touch a memmap= hole, which is not mapped, and crashes the guest early
> in boot. TDX accepts by physical address and does not fault.
> 
> Making the bitmap follow these options is not feasible in the current
> design, as a unit cannot be half accepted. So document that these
> options are best effort.
> 
> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
> Suggested-by: Ard Biesheuvel <ardb@kernel.org>
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> ---
>     v2: 
>      - Document mem= and memmap= as best effort, as suggested by Ard,
>        instead of describing the unaccepted memory bitmap.
>     v1: https://lore.kernel.org/all/20261125120301.223907-1-pankaj.gupta@amd.com/
> 
>  Documentation/admin-guide/kernel-parameters.txt | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..9636e662fed1 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3930,6 +3930,10 @@ Kernel parameters
>  			in above case 3, memory may need be hot added after boot
>  			if system memory of hypervisor is not sufficient.
>  
> +			This option is best effort and may break the mutual
> +			consistency of the various memory descriptions provided
> +			by the platform firmware.
> +

I'd move it out of x86 part to [KNL,BOOT,EARLY].

>  	mem=nn[KMG]@ss[KMG]
>  			[ARM,MIPS,EARLY] - override the memory layout
>  			reported by firmware.
> @@ -3971,6 +3975,10 @@ Kernel parameters
>  			Example:
>  				memmap=100M@2G,100M#3G,1G!1024G
>  
> +			This option is best effort and may break the mutual
> +			consistency of the various memory descriptions provided
> +			by the platform firmware.
> +

And here I'd mention that other memmap= variants are treated the same.

>  	memmap=nn[KMG]#ss[KMG]
>  			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
>  			Region of memory to be marked is from ss to ss+nn.
> -- 
> 2.34.1
> 

-- 
Sincerely yours,
Mike.

