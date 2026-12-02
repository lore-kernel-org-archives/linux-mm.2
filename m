Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 210BF606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWfioQ5U
Received: by kanga.kvack.org (Postfix)
	id 1A25B6B05CE; Tue,  1 Dec 2026 23:07:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 153D46B0604; Tue,  1 Dec 2026 23:07:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0427F6B0606; Tue,  1 Dec 2026 23:07:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C30616B05CE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:07:09 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3C251401B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:07:09 +0000 (UTC)
X-FDA: 85497707778.15.72F33C6
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7399620007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:07:07 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KWfioQ5U;
	spf=pass (imf31.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796184427;
	b=AVowxm2Eu1aEaRiuj0F+fXXDGyebmd3E00c2tuKcCTgBFkm18hZPEf9jix18BgeMfuDNsb
	Z+dFNqwEivneWDVk41XVIUzCqtku2FNCyh9sukalJG1PGRtoRvln5uEkRpy6nQKN0d0my3
	FQSxokF8Ivkte1Ml/556sGN7Ls3p3Vc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796184427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=WwU73bAAd4svtR6CjStG1rvqNNvMshDnHgYWJakHXQrwHQlLteYbYVSnX9o/i4ypa57lZE
	Zeqzzpb+h3cNcRwTZ4pujM5OMQA8Kp5qipgl0Zj0jKgJwA9r+93Ij2GQ5zF9SFE8PVIDLb
	RHEbE5X9OKl+C4bZ8kgrRi1oxwifILU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KWfioQ5U;
	spf=pass (imf31.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6080172b3a.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=KWfioQ5US5+4FeIS/J99P2wlzU5uGo2Ens2y1ZEAbFtIqnRxAxWf01DHcCe2eJu5Ms
         7W0PoXd6D8KaDRS/9bqfIAhQDlNlUKxFRdLagHm9vfAri8NRB7AxNPCDd3Uw9O0c4Xi7
         Gm71t3u4miZU1lfLiTcVbe/t7qWWA8ESoF+vbQ3HxqlfH5YO4OEIy7bI73HI+mkZS8Bv
         6BCwlCmId4AuUCLlITiccfN9vaEH2Zzvs3377HAJaWfA8DAxlDnu7/IeKA1MejeWkUl3
         MLQAuSooHEGXb1sFen1lAdfM6GlzyaLUn8t53QbDFvMQFamptpvdDNwTkY5J6Wp/EJi2
         7DmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XNewhqmXV7/seyDdACzJjLF3ODzgS2M/5D1QSwFRvL4OztlLNpFnvv66okZkpNZ1Qg
         C0CzJ4ok8a12I5EYIwIKE5h1oklJH6fBeIgX1VuBRls0+Yy2TFjAyJwYEkytwJZdN2Kz
         BEnkS7F+9jG0PiQr4cZL9mh0z4xPduDbQDEi0NHPq1crUph3fN3dd5i1sRg8dIUS2Mr2
         PbGN65a4MOCwDUpanaIN0Q7+Tw8FbPUCY+sM0h5jzn4VCGfucohbU1PtsqcZNvIEfKWG
         uBg3MDczjBLJvCegMmn9Q0PMj8D+9DsA0rkNkWbEsFCRRCorSE/rDBGY+uQ6LQZzw4G+
         UG9w==
X-Forwarded-Encrypted: i=1; AL+hErGCi4OHaI3m58QNfiF2sgf8AQTt7vL93Uitn97ha+Xi4qQRf/CT3x0O8ww9vlMAY86A8ag6mmEHsg==@kvack.org
X-Gm-Message-State: APuU4Z9MRnp8Bh2TrGWOnwTycp6zCPvt1AnhqfJyRLVP4UBSkZW9sr8I
	Fa9N8zTK1E9qeGgpC5kJ3GlL3U+TG4NvwhwKOe6r4nZ7OdtdHxB+PNP0
X-Gm-Gg: AZFdTZfJFHbvIKLsx0hLD1x5vXpcKFtAsdojbfnrtI2r1e3+MFd/+QWeDs5O13U7+dw
	zhLcFZjmULsFy2lvfhs/xzqeUWBDST+i5I+IMSbvwrWoTIOEeQ8rZ1QLacluou+rmeqtkse9vmX
	Qj061IFda/yc19389DblIWTJfheQWGrmYUZvHwlOpAeeZMAFjITVD5c8ouITPI7YNp7nJl+1zKB
	LAog3cYXoC1fkNonvex2kdj/NOxXzNssqj2OG657xqpJVfvT/bTG7adUEA/hqF26thlGkCQIc+P
	SC5wixn6ZDuSfC4U+kLNnO3PDZfOniS7Jzsh6uQHc3UQDb83z+Fqlr8WVQzpsNma3Om6h2iw14Y
	SosHDNhbkl5ldXOFWLnzlI0XTOp50NdRuCeHf8UkRkOa4Ix2BQcu2A7c2e5GCAYQ3jsfU6BIrr4
	aG8zL2SxquKLEjI7FbcZbkPCORquXWpMEoZoZiiSRsk9VvTPl95VwJr/KJKR4K0wLxRA5hUVI9F
	o7zCCfpD0Gkzvf/bgCnia5x1p+zXFLDMgMINyLYyQGLqtgKlfkX2/m0UiQW96WfgBEGQcINrDgx
	1tzVt+7taShLriUgO0INgTRg9jpKBGLNNWGzDVWkc10OL1VkMMZQTRSlaEMy0pUrxMxzJqMWeoO
	pds9AHaNZ5pU/tNlpDl1dcNvGCYf3l+cjiTLkVjREN/yWdXdgbQMehNA=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 7399620007
X-Rspam-User:
X-Stat-Signature: joz643n5w9kq6jwmbnx64kqyje7ozktf
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796184427-555474
X-HE-Meta: U2FsdGVkX1+c5i79xGZgzkig5kxBgCt1yhch6vJDGr0ojiXRPTNzcnTQBcTFow5+rXK9+rnZWKKLQEZR8moIpO5MlvKnRnzttkEYlRuDbkivwAspB2bnFC74foI3cz/N9euGXecic6PULp51NBBPO3y6pjPaaC0Sz2IL+CBBgil6kBOaaOgIdOwunX3klT2reTEk2TO0kmj4Y+qSfz9NXHzpWwj+0nSI9E7AA9v0wdbz+1XSu8dY0QESgIhULtT6BgogpSBgf2y397bg/0RPvM/Z8ZPqwu0JoWq1KpBhcAB7OzLoYr9CjGTKo6xF28cmiKxila/LXEQ9vqZuR40/r6N0wcPPx2YJTP1+mOPzDamou/0VcxpD1hmpwtjmrShNLc669O+AmofFnhdXm3NnZ+UHdxjOBMeHCQEDmL4ZwzAlCkncpnRq/WqNOupgXcjKR1+/QlKF2T9QzBwQNQ7Jn8TBm91zrpPVqni3PHIgYBd0lUI3DvQAvPVl3grNsSZvVMBuADBbm9ouuYyRJLImzzi2a8yb78WbarRFeGfuDBJ6tbnFEPV7/dK/ZcS/imK99I7131se+GGy+Cm5z2NxMz5fMyhkcRG9dqOuHohqEwn5T1McjlurTst5HmxGzohF7cQPnFlwzMPTVa/YsHVJEin/LRW82eSCrgpM53mNgf/be8Lqjmzvtx+lok20Dt8V49yeBVXrjlhoI0QdbS6DcJ/v4tmb7Zd5Ww4eBFvFIul1Uq032XuEqu9OAUKdd+MGm1yI19O9Z04PSjkpgzi+wTAC/IslYiif63u6+eVQm7JMO/bINqfphHXyXIIF0NAA4e3xx8s8N8px2p5rL72v+KY4atc7UAQnr2dNKszMuOErURfkJdygvKYEQ9bkCxrHIF1ShQBRoVcv/mCIxlUlwJeogxOwkTUhxirKLry0HX+x76iVeBvdtyWY1Ss+OIOB9PuzB1d02HyY234u7/3
 HHZa/auh
 IwIG/iRybAjQMxsS0xzi9Xx3/j2jQNuAqbps9JC1EbwvDzjDlwhhNx/g69gE/sAVsdEw93O+MZgpSa+bUSHIKMKh0iqnDT/C2zfxDbQXdF1nG5wQX7qcLe2WCH0YwFTGd/8Ls0nW9G6/V5bWUXjjouSV0+uiVyTYuuZqgDiWYRuJvq9U5EK7PXcReO8n67hEqh6AdkLi4po9es967fR7B+Rh3nVFYqk1lV0se6T0DbuWI3CJ/YdM1Vk/P9IUvLwhsMDFCepNyVJWkvUUJ+sKHb0dfP5CuGVp6QWFI88+Zk4Lyd/p2gfnO96uAsNJ9iNeycL1ypsXczPJoTjUQHQCqfOR9ajLCR+bNa1sijoI83gFsM4z/M8dBGw1FWIZLJKeQ9zZtsnDvPfY++ikd4ht5kSAPL+/P2tgm0F5RzcSf+NEJ9TrV7f9voVLrei/J5RRpDTjCKaYGjmSVeqP8tQvnbVhpKM36B86fh35os3WEHUecs21PVPgMcxBnHMx4USMIzgHXoO+GilM6L9ZWE85tEkWDrBIZeXnK3FO3w90lomTyovaa76Hng4ptYTs/Ip0FyhCe4z/l/aQtjMgYXz3sNC5gj9SxOfdFCGR7jVuggzU6PZxKaFzKFgPRi7pj+kPn99LdSrKXW5wvks6tp1LDBS697SSZRl17MdcAd2CblXBnF3yXQyKmQp+jP0GOGbp/SwpTMMGXzdVVeYacWRisSC59glN+vMRC+vCt8OD/PciHTGWpsfGCSnxJ1M8gCxP8Tyva
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr

