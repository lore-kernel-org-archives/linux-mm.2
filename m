Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69A6E606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFNX4kZr
Received: by kanga.kvack.org (Postfix)
	id 872BA6B05D1; Mon,  7 Dec 2026 11:47:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8221F6B05DE; Mon,  7 Dec 2026 11:47:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75FAC6B05E4; Mon,  7 Dec 2026 11:47:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C1FAE6B05D1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:47:48 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5DA7F80A5C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:48 +0000 (UTC)
X-FDA: 85517768616.13.35B445F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id C3A6120005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:46 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lFNX4kZr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796662066;
	b=hcyI/y5U/YiWFRYrFNcYoFJ1uxRVtux0jNeFuk62vPiInt8OnJ5Uqn5/awDjvUX+vQ5kDz
	kcY8r+/4WgwvKm2319MguI7Xyn+2hegP19hyS0PXMD5CGIvYO/KyN2ApbbcwNJ81iqZ1ql
	hOERwXQUkLPQu5mHYgDDxkE698W82Ks=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796662066;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z4FcDJxmOE1xSw78M7Tn68lny3obiR86tyBeiG1/Sqs=;
	b=riizkSheJ6XaYewWJXUato7UF406jVwjk7itz9nS2bcTUouG0xSg2GuWooiSUC8nv2PQi9
	TULzT9MITUbAD7p0ORibl8rjYnyQ56mZQIvHAIEn1AkMyGvokTqUMJ9/esASd7a0RAmRfe
	fH3OvPWDk7zC/x2XhWhQxqMqw8kCw1Y=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lFNX4kZr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 851CB61945;
	Mon,  7 Dec 2026 16:47:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7811F00936;
	Mon,  7 Dec 2026 16:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662065;
	bh=Z4FcDJxmOE1xSw78M7Tn68lny3obiR86tyBeiG1/Sqs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lFNX4kZrSssKWCGb+m7caeYqDkqxqyyTCRTJD9sQueXx3HLYmZCVZk+8gm52oXxOV
	 m3/epMVZz6J07BSOj3yeGJlmj3U3IixLXLB3PqL/zr6gZOd+rFRVNMyHmp+ZZrYYFR
	 LTexLV0h9JzH0o9LpFcFcjxSHlykQQmZqAmxQ99sZk8P2tOAxaUpE6okdIXHmTa+68
	 n0YSHjHoCnPoFVqZLf3jaEkTwsDbe6NbLKHA6T4xYqOavDOmr6vZTKTYWiRv+nn6Yq
	 cForigfZF//pjeWIXtlsTk8ls/xzGeCmqZOo1Hl2DUdQ7fBzKskW20QDlxbEDf7D1E
	 24mHHrW6juRCQ==
Date: Mon, 7 Dec 2026 18:47:34 +0200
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
	Karl Mehltretter <kmehltretter@gmail.com>,
	Dave Hansen <dave.hansen@intel.com>
Subject: Re: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in
 confidential guests
Message-ID: <axbjJir3exX238tK@kernel.org>
References: <20261204105341.252273-1-pankaj.gupta@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204105341.252273-1-pankaj.gupta@amd.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: n9h87gzibtorsaksudzeqin7sm3y819x
X-Rspamd-Queue-Id: C3A6120005
X-HE-Tag: 1796662066-603877
X-HE-Meta: U2FsdGVkX18WNXM3o/DCdN6Zp119Gj5J4GgPy5Ll9GV5ctA8HSdnKf31olYKZge/wBzOtRKFB3eDqYtOPnAgZdntTSlJRPjioC61Mu5FBBAZ0N6hkYNTtv3+m+juMg6hHW0RPTGmZe7c4bqpVa2vTQ34JjEytgSYChZf+o4uMQWwnAiAbrX13JC6G7Gx41Wpmj8oyxN0mQRN/h5uMXRj73iR3XifiBTI0+iz6wBIsnlW3qWtKuuqvn+7afYjuxKUM4d8KZ2bBmAQ0aZGtzfMCghsG++UGGoMEBkO3xqnrrKEcaExLdofH38fUkw0zR+6ZKoDD/oJgTodpB05DQnK38S3M97wRwGBjRIxkdQ7DL8y/eXW4kcRr4D1X1T92N5DRkdud6imutiN3EeZdOkaBECC4oozZ+tlJr6Pn6EUa4n4AJeV7wmVY8Eh2UpZ+UuVI6JolLXQwpOGqEh3P8veyZyo5Y6fu4vxAi9QYcz8AVno7YAXat2RgQ3VKWCOiPSDWTmfBsV29donIr+TNNzD+5l4Dvoa0gMJMak0itA2m+ugHDWEwHH/Dk1oA5tjJX69+XW1JuaAYnmCikC+Qj80vBIgpP84zEUkG5nORfv3LbtmXQMY6dUviTP70g51z++SR7nHJYWrMDNXrDOlYpLAzLvXGvY2S9ej7g3zHjpy4NsOVZDw/MJH06kjJLxFv6m/5l9IoXwKHI7VB8yLZBlLKlYhpQIgD1/irgUyy91N/L0TCTTamJC/sKps5mjzeC7rx+twq2aBoEB/9n04tO17U3+7tjW9jm+Hf3wYHa+6HjiGgk6Lzh8hBMfrluZRzabEcOhfai98n7EjOPH7ddEnS85nfZR2WjcqYtS7h7FuupWCR8OfueXxOeZF+2QUeVktGouqQX/gcy4YdCrxHTXgDbRfMfHSa/0Nmg4FC46QNrVcbj8PpsVzTZuRiSeG60CD41AY1FMc6/y26kVCeHT
 pJpxQjRc
 o+ZhNH2DWHz6y8b9nJMgMeTPCb3CdRZBsREVT+kUpJ2p6ftCyoPMtdLkhZKKe5ISRWSEIgjwxjFs9EC3y9LZ9To6Yn+poBQnlWkYRwIzEjxV+KcnzHlu0yLxGLXewzsOEJHfpfgwlGuG5q/Ggw2fh0LLgip+ba4Sv5ftZ/tpy4S0n9unptJtGYxW/py7AlkP6jDa3h0BCe471BpqN0+RTqzLafwnevKoHcx6g4C2oPcHJyPIUTy7NhjDO/V03awLcjttSTEYbsCfuvECbFfL9icdKt0KNc7u89OVF1JriUKKf/ZwqLhxoNEnUht/Wqj4OdOY2Gbr8SiYiwDTJb+kxJNDdmOHuPup8ATLfZHwR3LyDc3is2PmjaGiO40AP9LW9A7Ku32f/3Y92vlOPOzIBZQA4zBl2Bk3h+dQrwIjnUburcWXlZuJmA06BF+99IIDtKXq+U+IJsOUwHh5B1vMwpH8j8o5fdF1JO34znazd2Af+Waj7qeievIkRUuOsaGPkP+ohOi4cMFwUbAsyT4KbHS0kLW0p3/H1MqogLD1l5NPBz4Ao5HgEzUNIHIpJqlSmlSzVn/riedTq9QAaYZws0+baQsfz4Uze1NOLF62Z837zfi9C1xXs9evJXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:53:41AM -0600, Pankaj Gupta wrote:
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
> options can and will break things.

I'd make the changelog more general and bring coco guest as an example.
 
> Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
> Suggested-by: Dave Hansen <dave.hansen@intel.com>
> Suggested-by: Ard Biesheuvel <ardb@kernel.org>
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>

Other than that:

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>     v3:
>      - Say only that the options can and will break things (Dave).
>      - Move the mem= note out of the x86 part (Mike).
>      - Mention that the other memmap= variants are covered too (Mike).
>     v2: https://lore.kernel.org/all/20261203113547.250526-1-pankaj.gupta@amd.com/
>     v1: https://lore.kernel.org/all/20261125120301.223907-1-pankaj.gupta@amd.com/
> 
>  Documentation/admin-guide/kernel-parameters.txt | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..a8617544b225 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -3915,6 +3915,8 @@ Kernel parameters
>  			 the hypervisor, then assigned to KVM guests.
>  			4 to limit the memory available for kdump kernel.
>  
> +			This option can and will break things.
> +
>  			[ARC,MICROBLAZE] - the limit applies only to low memory,
>  			high memory is not affected.
>  
> @@ -3971,6 +3973,9 @@ Kernel parameters
>  			Example:
>  				memmap=100M@2G,100M#3G,1G!1024G
>  
> +			This option and the other memmap= variants can and will
> +			break things.
> +
>  	memmap=nn[KMG]#ss[KMG]
>  			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
>  			Region of memory to be marked is from ss to ss+nn.
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> -- 
> 2.34.1
> 

-- 
Sincerely yours,
Mike.

