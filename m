Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25951606A689
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 19:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NorcIPbk
Received: by kanga.kvack.org (Postfix)
	id 4C65B6B0631; Wed,  2 Dec 2026 14:00:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49E1E6B0643; Wed,  2 Dec 2026 14:00:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B3BD6B0648; Wed,  2 Dec 2026 14:00:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 056626B0631
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:00:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8845AA0313
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:00:32 +0000 (UTC)
X-FDA: 85499959104.20.2BB4326
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf01.hostedemail.com (Postfix) with ESMTP id 819D84000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:00:30 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NorcIPbk;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796238030;
	b=wOtlGwwXe+QhGKxBsiyx6INjcfo7ou9pxBguH4jBAA0yn9t2rVRQq5rDSaItq08KlW0Gqv
	3puUkAXJMPR1AN/07o1kKmrYfmUntXDVSh4O6Nj/tn5shRe/NPFFCH7E0S/XKyj446qqpD
	1sJKHvxusD4soFGQ7KdwyPZ+gQjTfRQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796238030;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
	b=T6cfh1SyIlQ95GPBLB+mHJEcyfpc/CWkB1JzYB3rhXw6j/yl/UluDy05H5xWbcpXYuYdIJ
	hkStnoeJqUiFyI1ZAIa3UBLMvaFCpy5yTKSYAKSQ07+8dim29G0aAVWHSo5aqFAzlxSd+F
	xk0so8lVkt55Vv9YMFZwYgaUWm7AxcQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NorcIPbk;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso128289895e9.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 11:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238029; x=1796842829; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
        b=NorcIPbkxiUeu0bpiuxC44DD6qyECG3tysUBh++PWf75jViXt2e/TK6H3NmtTWvlKi
         4FY+GrvXf49HU8xLc+Fn5pqJ60cZIED6VTexsh4tGXyUKqKjluQQMbI+5blRD3T3Hglk
         LceOxuu60cqb5ewo7P9Hlp7od4lo4plTVXlILsikeGNT+DE/8OOI/9qTr5Y3gZUQT0R0
         8XDOE1tXWBussccJK5MyetKvslANiIEcoFPeh6EcAu3cqDI+i4Wb0LPoTv+iwrU4d4WR
         aaA0kwox17Y/PJaDLln7ZXRq8OggUC8NRBFnZ5vVw77ZN74GxqzrtEw25FSA9e6j7sxR
         G/Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238029; x=1796842829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
        b=GaN+wTSA2V20OZC2D0y0/qjYmM1zD23ENVU3qK4E6FFQB3W1J3UBlYaHEP/kJGJQ2w
         dbM2/6TxQBM1D15pApq+Dqx6G68cWI8S6f5jHgB5FA/fjaxwoKA6dgd5sz9x0oDwhO2g
         +bxX1v0npafWvBa9LtXJ4wpLwd1bKRfuu7PrAfLQcBkZ8bumm9N1Ph2XQ9GaFc+mO8H2
         7tqsOoi9c98R3Nyskb/iYZP4pk9TBmrPg04ToFj1E5LFHFgNmjGKdrWbZRHhSAhtLiWe
         749HwxMj7LLNDl9znEedlLQgLmR9Z7cub5BOuR7LPNCCcHBHuqLn9DikwgU19FSieIpS
         tpNw==
X-Forwarded-Encrypted: i=1; AL+hErHb0QTC9HIlQUWVbkFIJGKSl/44bdhjEY9NEP8E7y1O1u0ipPvdrJInI8yLhL9R4UaqHl7T4SqQ+Q==@kvack.org
X-Gm-Message-State: APuU4Z/xaAvbRp0J3hA7Ou3+EYme0qOqbQDE85Zgd1SweFNFSkDM+7e7
	FAzQzWkvQ1J50zhI+UMIbMwqBEa0mi0g7jcD9l0ABs7AxJU4FqJFyJIw
X-Gm-Gg: AZFdTZfJ9AQm1/+qNK32342SXTAd5rX8xi8bmWSHaHtMFoiBb9TYzW76LXX4J7q7hlC
	fI4SBV3oY0EKUjnGayNVSxr+BwsgIGNz2Da762ZIZLAvEwvU2XX8WXsvyVzwCzlS8VOB0LnDdIl
	U7wmnZwCuyOf7VS09bRrDnUHPDd7irhIv/phcDnUWHa6lDa0ysk0ELEXu1CAOQQBGW8Gz/P9EwP
	6fQgXVohZwnjoi4bSC4w5wzai/jV6eUCWCCqHRakeKT0/VqZrzAUhJ+FTU+bK6Y0QmX8RIUUaE5
	m6fZh5xgKoqDUhckIfA/XM4G85RgjX4MmuGB0lkwRjbS6VqjcQbYQOusB7bXsB5IjHq/dU+MPSp
	gE7RHF23zG4h/DUhM/o+uVl9rk578NoU4hA5GtvBKAVuPKGWtOUZFXCnIZJ2faYENFqXLP2Oyu8
	A3K17ptFTaSw13AyORFNwSCbTAgoguquA8hJcwyirXrTGDk0uz8li3B7vtpgV/eLvlhX5M9V2Bo
	h4ivpxTZRFIet/o7dQw83Zm29pkw2XMlFYhT+vEL7AQbP2RXrTT6pcpVetvXce+/Es8KGEh2+aE
	vDBAFBzgUt00vTDMQURvG3md6vt8MjGr6UEw/OsJS1+5NjraCP+iccO8m80qfrxh
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr844364535e9.20.1796238028776;
        Wed, 02 Dec 2026 11:00:28 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc9f80c59sm85003845e9.1.2026.12.02.11.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:00:28 -0800 (PST)
Date: Wed, 2 Dec 2026 19:00:26 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, James Houghton
 <jthoughton@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe
 <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
Message-ID: <20261202190026.2b1de6dc@pumpkin>
In-Reply-To: <e4e5bc3c-0988-4164-87b4-039c451c9530@intel.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
	<b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
	<20261202174146.2a41aabb@pumpkin>
	<e4e5bc3c-0988-4164-87b4-039c451c9530@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: nw4zzhj4a49fbxqph3ikiic89yw6q6ci
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 819D84000F
X-Rspam-User:
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796238030-765665
X-HE-Meta: U2FsdGVkX1+AGPhC3v4GJonBRZocMmNL0UNUgd0jRh9Gl4o69R206WSRJY/iAHFJs7rIAx7Qnus+NITaYb7XHhB2toPbjLgl9XoFbBBHlMKR/U6izvMqJDnUf2WlIgmBzfrg9wLh9VQOLjp9gGoRYiBZFFVf8a7MnWP7eYteIh3168P3g7pfyfZjHkqOYiB1HELgaoCMo6wZcNs7bLzUXGUQiB/I1Bvu21LiIo+RPc8jX50jTP8qlmHdg9YduY+OtZItHp9kwyWxbrFnxuxBnZ2DZVXdrtUaZpLBvoUV8gF4XALz4yMK7JfKpq5TbR1IKE3efwjmYinkLaL8SAZORXWC5t8sXoPgkYbtMJ5xdDZFa9/Ls3SYIikpw9JrTTrMKfNZnvZsvzoReDtqxzFD2P5YXOyuo44sAIq73KyFliDBYqBRwHiD6lDj0IiAWKnt5frUL3SdWKlfYOgh/AsphE1AeDVVEuo5MAtHGy5mgXu8lb4jqBEtfAQdX3Q8WJKkCUIt9rfI2YkAE/1mqc8Re1fRhnjL586AJqu6I0zI1GMfURrB0RZwoTQ2my/Jrkt37cYzx0Xcm+L66bxyaqSNOYu5mRTjINMpzSWsAdVydni3nf/ig+79BPPZqmOM32z2KWEJICr22ori3loqn+PSmSI/+G1yyhULMLZBwVv7VmHPOEZf/VMwLlAArBoLJSS/09Os4F66pxghx4TV5jYRlOkU+LEA101/mp1RfFBpqb06WKQ1kf9wvrr6jZK5LnWeWSmHdW6o9LRdqjLbwFa0x5DDu3PvfAw2Zyj7teWVQA3vHYprD0d4Juv7efR/8XN7x1Iy3G8zePViW5LfqfozR7pqOztJ6gwfw6+7PcujeeLFkTo3OQXiOAJ9HLi9k2EYHajF2b1qFKmBGiJ12NFFEW7/b57gHATszQFvpnp9TDpe6YBQ7BnvDp85DswgM697XklXmEYoQ7Ii0kLkvYg
 82TwhW69
 OO2mAqsPqIxzFkO4fyyuzKq92TzGtOUKBh9ClS0JvPnSAjmFzsfqJujf/QKmPKGxp5vw1EWDQqJtwcRJkryJs4L2ikQjM/Uo16ZUcCK59RLnyi4JpyuBewBcLw9T25erO67RIx4l+FJ9ZgkIB+1Lj3acZEVEgcW16bckWllzgeAh3Jk97CxeU8e5wa8CM0ypdfM2FgoPXNS+vByTaqvEjWb62e/eYHRRwAthoXxW0+xy4T85JS5zgABGeh1PVOqY9+NGtzNN9LCGMvFR6fNYVKt0ErUeOD5DT/dP8nBAUrYM3gVeaTQV7XokNwdLeI8VDGgEjoLlbxWhioZ1wwC5OQWFsOYZA6G+9i1rgkDdd0Y9pcKiPGApPsQO4GiwtoVNMNPBSBDLHW6A4i8mBO+1jASDA7r9uHpZFr4O0z4DnLVIocFW7ZhLUNspEQRmgJJeSeJPjHcpqUXz1e+6LBKzX0gHjCAfClxPJPTUj936nV18mer5R95xzQGxcp9nhoaaFEoDpWvhaCRnmU+JLyHBlM7qHa6xg4ZQORdSl8uCNBXBJqSWYb7dlyvrMTVnLUxnCev4iKEo4Nnm2oxw5dIGCEhagw1+M8Zn19DlODA3KxMJEo8tFl4g0qKOEflEwYXD/pxNx6eIFus2C33F7gaYc2gDD/eqO65YCrRE64xP7UnsYIos=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 10:07:13 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 12/2/26 09:41, David Laight wrote:
> > On Wed, 2 Dec 2026 07:24:13 -0800 Dave Hansen <dave.hansen@intel.com> wrote:  
> >> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:  
> >>> Also about the masked user access path, the principle of that path is to
> >>> be branch-less, the whole purpose was the remove the test/branch from
> >>> access_ok(). With your new check it is not anymore branch-less    
> >> Branches themselves are OK.  
> > Sort of - unless they get mispredicted.  
> 
> My point is that misprediction alone not the problem. You have to pair
> misprediction with an attacker-influenced access. You can put all the
> branches in the world in to a path, as long as the attacker's actual
> access is neutered.

I was talking about execution cost not speculative execution issues.

> Look at _inline_copy_from_user(). It's full of branches. But, it's safe
> because all of the paths to raw_copy_from_user() (the potentially
> exploitable access) have mitigations.

I can only see one (x86-64) - and that should really be optimisable away.
I think the code is basically:
	addr = addr > KERNEL_BASE ? KERNEL_BASE : addr; /* cmov */
	stac()
	asm "rep movsb"	/* Aborts with rcx != 0 on a fatal fault */
	clac()
	if (len)
		/* failed */
In the non-fault case 'len' is %rcx from the 'rep movsb' and zero
but the compiler can't optimise it away.
	
David

> 
> All of the paths that lead to "goto fail" are safe because they skip
> raw_copy_from_user().
> 
> The can_do_masked_user_access() path is safe because it masks the
> address (mitigation #1). The else{} side of that check is also safe. It
> has one path leading to "goto fail" which doesn't do
> raw_copy_from_user(). The other path has a speculation barrier in it,
> which makes *that* path safe from bad speculation too (mitigation #2).


