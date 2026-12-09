Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60363606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 03:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guUWzZiB
Received: by kanga.kvack.org (Postfix)
	id 164396B05B0; Tue,  8 Dec 2026 22:46:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C7206B05B1; Tue,  8 Dec 2026 22:46:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF80A6B05B2; Tue,  8 Dec 2026 22:46:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C74716B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:46:37 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 987EA1402D2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:46:34 +0000 (UTC)
X-FDA: 85523057508.28.E09D61A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id D00D78000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:46:32 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=guUWzZiB;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796787993;
	b=JA0htu7enVPtF5vqmscEbVbXqC7hduowDA4KXLti0iVxXgYw+OLfwcNWjr244Xc3WEzL5+
	OOkpnFRkRxcZVtMxVybyeEhWM7m/vASZWZvZVoImxLCQRp1t8VszTwEMZTCs1Rnylut59n
	5U7YOG9kMyytEp+ArNGWFptTs4h5vJw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796787993;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=46YPEmDZsUNuRfZoUnISebR8cmgaUFbYJYmDvOSXcS4=;
	b=PjRR4e7+jGaqMfyuzJAY+5gewcgNCVauwCpKzM+8zxQgJsXu6q8m0HYxDxoqFOwqXHtLtY
	Kb+J7gRjuS8bKrCpRlEnZWTDwvd0ot7chSdGRIEr9rkLr91+e/2RzXBvlzRkl/fcIqCodK
	uy89TFVu592gS0ASkeohgeW+0rOZk4M=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=guUWzZiB;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3513C601FA;
	Wed,  9 Dec 2026 03:46:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B161F0092B;
	Wed,  9 Dec 2026 03:46:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787991;
	bh=46YPEmDZsUNuRfZoUnISebR8cmgaUFbYJYmDvOSXcS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=guUWzZiBwy1lHhndG2cvInfhIGKjiFAzr4E1/UMJlL0vjjODykQw15N1UCtPbAeaT
	 5QeEp9/smqZ678OvFlMc0edmZmKx7d53hF28VWUg681l2q5P3qWxLZnYVyurGx38L9
	 Q/gqbkTpxfEkFuPwpbnQYOQP2d79hfgPM2cvPnenMgKcNjjWkuYRvRtUhm1rpa2+n6
	 9+l+hOdhwUiOGsC1Y/oyPUE8RP1o8QfQU14+f+xF+j8ovk8t5Jk6A7DtR0j6rXdT6i
	 ds/MxGRSnU2y9cR5lw4pMGqno5WnfHuo6zugA/1Jm07qUlQ0fypbsdZt7E40VqewUx
	 YqIaxe4JYlX7Q==
Message-ID: <sashiko-outbox-257990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Lorenzo Stoakes" <ljs@kernel.org>
Cc: "Jeff Xu" <jeffxu@google.com>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Jann Horn" <jannh@google.com>, "Pedro Falcato" <pfalcato@suse.de>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Kees Cook" <kees@kernel.org>, "Andrey Vagin" <avagin@gmail.com>, "Alexander
 Mikhalitsyn" <alexander@mihalicyn.com>, "Shuah Khan" <shuah@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Jiri Olsa" <jolsa@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, "Andy Lutomirski" <luto@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Huacai Chen" <chenhuacai@kernel.org>, "WANG
 Xuerui" <kernel@xen0n.name>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Vincenzo
 Frascino" <vincenzo.frascino@arm.com>, "Paul Moore" <paul@paul-moore.com>, "James
 Morris" <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Randy Dunlap" <rdunlap@infradead.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
 <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:46:29 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D00D78000C
X-Rspam-User:
X-Stat-Signature: uoyy5d4azm49je3sdd7kn9gs1os6i8a9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796787992-415651
X-HE-Meta: U2FsdGVkX19DDdMl2nxTcXw+fmnK84j9Pe7zYNxvZ4pcpWyry3nZVplDL8SRIXV+PT+AwLEqIhWhZECIW7OmTIOpRgeQMmZGZRuM09ZyrFJiR2B8dO88yyJUCy0VcmmvCCYpiFSI5EsWEyG+tDXleGV52HB8bLwFxH2zjU+egVHmODBQXzp8x2HoPRBgFa899bDYOLs6rokXQGja0wz9ig59rp7zZ3QCn9HG1l+sC67cgaXOoVBSj3oS2NATehr5OvXyl7i9xwxy7kYVKIoIiuee1Gyg6JkjkjJcr7D01UiFQomOwcQnPHYkQCk6/UmTFnJRaeUByDk5c9C+TiojkynlrwEIyHfglzFDSetWvn5wsduFU4163J1qfOGMjv44q/DaulrmfhJmlyLq1RHVLmWxyMWF5Js3BzvMtax/d4Fj4MH/vV6uF23KogUlBSSMsu17LN7ID7Yqk7/pPAda0R2ZOAE28Jo/gXet7Xtl4Cb3Eg7U/6lVQeOExwBXua7oeyBFdTQ+hAccN7VkzSI65D3kT1sb5AO3wmMYsgjECmy2oit1Dz7DTl5us1vdG2oGPAyj3hJ1vqi59X+n9M84kIRNOvtqla5MvrEb8W2IyRpoHBPhMaf5QKU6ksDEOCXB+YUqZD/bjgaUPJ9K4xroQG78s6NzKaExHoEUHAc/LhdQiSi+2KdY6BZbVR7OxB/NrrDsXJZUwm3/I6nmMZNIYTM1qKZnClj/qvbOTQOWH79MUokKMH90PaT3b6D8GYQARWnFb77cjETG98B6Mu7EnchBZHjTisVT29XXOmbmawlmH1MBjtvLosWyiumHCnI9xOORTlf0vCUvBv0/qSuBzIIaIgdKP1FVTLYndpd8JWAtoNbXDNVBaD5rkEZbDIOvsF6m7OAPiHz/4WJe4/802CHAhjuAXQyvgEDMPBGSfNyvIj5VF1bwrn9N2ldSqYcgxxmp7Bf8/vohoIYMyTM
 Z8z74ef8
 yQXFdPeGuNyupT6S5HjeMQ9+0VabGAbhv0gnzZ/Rgh2yg0xoFBJpMxuwuWFH9SqnzlgGPJroS5MU4ThdVKgAJybjCuRPCROiXVDOMQhqjeisWEXrCADURasQP27tGVo9RUeQahswr6UX/utMMJiPuFODe4F5decBtU06G+X5O2KHmvKafYhA3k715BRYtvJt8ER6dXyIfaMGhuTEUbaVmFb1BFon5GZbrho1C1yD1aatqU7CfwhbnAG15QyPMbGmceAw4ni9VKBce1ZfLYuyOMePi56G/dYM30stoSl+Gid2k0+AUnx64DTIvPQFxVsoA1SqqK3Xg+Bv+dbUPRZcZ6ocsKiA1PxhhflyDPOD8uzvzf9hoLiRKiwo9ofeeUVoTM42P3WDJnmK4jqNMq0r36IX/BFEPR1Wu9p4HvFWFQ4A8ZrWp9bpaQu+VhtyC7P/cqu1UoqM4Q8/HqWAdxxvfeRAcVC4TtKIb+EFPMkmo2DllVrmhapZO2tpac9PU8/VRNN7+8HXE+EdT2LFhcfAL8jGI2kPpop1IIqhpVzoEHgrhCrLXDcziym541L+zHv/a/qtZtvkrl2JMCTs6hQRCQIhl7ciY6bsa9F4Ue53LNixAVNE0t6qEKXZKZWwUPJy7/jA4yCIXTF8jg1WX/izgJfbJLGEA2wMshgRbSEYU0fNtU4tJ/TVbmiWYRCJt+6idZP27iF/hwkWWw1gfzKVbPiveBIDuHL6v3X4YdO2aP9AiPjKRrcrYXM7FoqG99gWiMsIzpbEACjX9T+x0ClF3TTEU4tb66JFPXaog/fGqGJtzHkTIr7N/qXYRuMqxSS/DcE0V
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: MSEAL_SYSTEM_MAPPINGS left in security/Kconfig instead of
  mm/Kconfig
--

commit 1ae6a18a11fbbc1eb08ccf84a9b2045140297b6f
Author: Chris Down <chris@chrisdown.name>

mm/mseal: seal system mappings in __install_special_mapping()

This commit seals system mappings directly in __install_special_mapping()
when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, and updates the Kconfig help
text and mseal documentation to include x86 uprobe trampolines.

[ ... ]

> diff --git a/security/Kconfig b/security/Kconfig
> index f7bf6cdc6229e..a773985726a39 100644
> --- a/security/Kconfig
> +++ b/security/Kconfig
> @@ -57,7 +57,8 @@ config MSEAL_SYSTEM_MAPPINGS
>  	help
>  	  Apply mseal on system mappings.
>  	  The system mappings includes vdso, vvar, vvar_vclock,
> -	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
> +	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes,
> +	  uprobe trampolines (x86).

[Severity: Low]
As reported by Lorenzo Stoakes (ARM) on v1 [1], should
config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Because this is an mm feature, leaving it under security/ means future
changes to the option (such as its default or dependencies) bypass mm
maintainer routing via get_maintainer.pl.

[1] https://lore.kernel.org/r/auCxjbvY3qPv1sV6@gremlin

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796692823.gi=
t.chris@chrisdown.name?part=3D2

