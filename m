Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DA36606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=JyxHxJuH
Received: by kanga.kvack.org (Postfix)
	id A33506B05B1; Tue, 15 Dec 2026 15:16:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A097E6B05B3; Tue, 15 Dec 2026 15:16:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9466A6B05B6; Tue, 15 Dec 2026 15:16:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6CC1C6B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:16:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 043751206B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:16:25 +0000 (UTC)
X-FDA: 85547324772.16.474854A
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1FC8640014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:16:22 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=JyxHxJuH;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.45 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797365783;
	b=ry2SqanxJIHMZp71BOkOzPt4aK9ShCTWlhzmlvxfgb8Kb5/WGn2re+MySpQW/kxkE3Ed8Y
	YP2rdIFQrDBPsHsVxCJo4k8Iy4x1bojrc9VlXFHsLo1pPb0VHgkNdc9kKOIXjRiQtgZZSQ
	eoJD0GgoxrArDLxRGWREz78o2QoiGF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797365783;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K3Hc2EpRv/gLs9O3igJEywlNyVII4Yk7wG1kBBy43dc=;
	b=v9jtyYEoivI2rzFOrTfQzuYOe70rfIBhWrcZ13ngrbAYG0zPVsTDWVGGo2Qi9ml6ugIrTW
	w5h1q3xnjeXU5AlHR7fRvsLOR5CKVtl/Y2SELGVxHQ9ew78dsKsxMnlFg+AkgCrxhbeItj
	IMla5Sb+0lTGj1I0ib2+pCYFAz4jmiw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=google header.b=JyxHxJuH;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of torvalds@linuxfoundation.org designates 209.85.218.45 as permitted sender) smtp.mailfrom=torvalds@linuxfoundation.org
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c52748f6330so186023666b.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797365782; x=1797970582; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3Hc2EpRv/gLs9O3igJEywlNyVII4Yk7wG1kBBy43dc=;
        b=JyxHxJuHQY1Q2dwUcGFZ5qOKm2cwGmgdzBkmuOh4mmEIoV7XQyruwOme4c8N3mhQ+1
         l+UK+Fa/sQc8SrCy/MI0RIm4TPawIfLkyjY1W0ZyMNupYPSIvTncuDVXrqEAqQ2pqd2W
         LotbLxxGl6o7Y2rs/wJLVypuLT3q+NIbjKNM4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365782; x=1797970582;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=K3Hc2EpRv/gLs9O3igJEywlNyVII4Yk7wG1kBBy43dc=;
        b=C+Sg1fMejZszn3VOvhs/xA3LwCqrfPqVswGWKE77rPtqXB2sjjSnD9h07HxKtR6Fdw
         iXbbnD1IZismmWTRRj/rbrUQYu9M4b7Xr+5zbJ7lD5wTmDB6rLUdVZxEZWvxplm0gbmz
         mzExk4XEHTsnRxAjoYLKptWlFO36/5zZ1/0/bt3eaxrDdK4AT5X0Y3/MA1I8r7YsvpHC
         CFXXyfBrEshTvyINZLr6/ECtVfoc59CHgq3wXNFnpFILDsoij/fMmFuTJ4Qqed1nz1+L
         oLmbXPAtUgUI5VZ896TrgGVpIAQrkWyP1mx5BBokBPF+OSGC/P2MSShCAAl84RhIteJ4
         yMdg==
X-Forwarded-Encrypted: i=1; AL+hErEv1wQAIkLgOmJncUkb5CEUSlpYbLryeDyLKbmOfU8b9xRJhaOYududDDC01sKK3uKJrhLLqwBmDw==@kvack.org
X-Gm-Message-State: AB4q+uEcUkaZuVHCtof97+y7o2wgs8aEPPWVT0w0lfbDuhSokadNQ6PQ
	jMtUdkEnIEPo5YnuGZlFr+HESuFiis/IL4dlYRJI5N2QFXi6jNRw47LAX0YufrqLjoH+KOYkPK6
	SngK7g/froQ==
X-Gm-Gg: AZFdTZchArQ2xkygpXk0QnzpB9GqVL5xj2lDtXWEcROJ1NL0tqzc3dJyMA95kEeaoAT
	v7+DqEYA1C/b5nWrPDWfRaTifY9EVROYY2By9RUPHHGQH1sUslkdo8tcAlXIuFiItCy8l9fOvKZ
	yZEHGR/AwCZlihjZa3tVvjw9139R7U9YLDh/hYlz2OZfAziKyXeZzL7sMFDM96dvUyGyB90MPsJ
	aA20288CmdBRwh6gJXuphpqEZjJWpiwe/7gd8M6t/uKoEu3CWrmNxFttrLAcU28Uep39nTd07SP
	E/bI51Psr/nuUSxq3PYfbNwvyR6QFd2Ll0nSEFBpKFfBZWAOQVhWcMhvmr6vBn8I/i5iShubrEI
	35qwXqp3fCG6OntQUUXlxc2GMZKXwU3x5mCbeDnE85kKXXKBU/oYj16XUvREP6VVeq/egSE1CMY
	NGFko+0K4K5ICLI+IYYR9e/acWArgu1+ESNH/Vww2I0FTpMYem8NVmr1Foh3rsdflQ9tDd7vwNk
	6S0vjccEaZdJDT5EJDUmZ1WVkn/egS9G+nl+t5GHxpxa8KVz/ZFcXM6IqEUwnRkCUfMt8kZo1j3
	v0pH8PjdDS/XqUbnYYt8qj6qQEWCo/UovblX0JDXDEMm2/aAcGCOUr4GIRygqM3sk6Edc9lXDxG
	orhg=
X-Received: by 2002:a17:906:7946:b0:c55:8c17:377d with SMTP id a640c23a62f3a-c566e42917cmr50415666b.4.1797365781532;
        Tue, 15 Dec 2026 12:16:21 -0800 (PST)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com. [209.85.218.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm9947466b.84.2026.12.15.12.16.20
        for <linux-mm@kvack.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 12:16:20 -0800 (PST)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55ee895fc8so189766866b.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:16:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFUyw7BhB/C3LL1AX+5CAKwViLqnUybLx/AQKiz9Pj51tRh0jCofLKxWyH5PsDn4ZMYUK8WMGW6rA==@kvack.org
X-Received: by 2002:a17:906:7946:b0:c55:8c17:377d with SMTP id
 a640c23a62f3a-c566e42917cmr50411966b.4.1797365780067; Tue, 15 Dec 2026
 12:16:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215141331.35341-1-mason@kernel.org> <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
In-Reply-To: <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 15 Dec 2026 12:16:03 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
X-Gm-Features: Aa3M54oX6w4fLNkrbns2mu7FDe0_2roTtSGmyD8Hgx6-CL-07wuDqwCDWVePYFE
Message-ID: <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 1rwugfjtu4awyyesydogzfquok1ifixs
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1FC8640014
X-HE-Tag: 1797365782-511547
X-HE-Meta: U2FsdGVkX19PIRV4A5WpDrfE/YauLZcwPbGgIRHT8/86MF/QdcEdbZTvLdl7TnlRwLr5E8wWmgZGEXlq8IWCLnSKJkAJCGAGZZCcBiQ8FfmVCaW/ixu+/yvTSXE3dcKeaLs617WbvpGJdmUFNvvTub/t+FZ63oZ0tAgFlEJYQwRGSZ26HQGqqICSR/nmSN7hClQLGLQViHUPBjdRO/xGNtNT2h0VCeHmfUGXRGlEkCLSpWsud3uJ48WLpmzQqR5UdUJFTkI5xjOtti268m+6ONajs+C84MH8szTCa9b2fCvt4xphlYQBfotITIwSXoSNhhNltVSEhlVATl0ow63Iul/JnYoWU5lU1HH0OwsPfAeCnBN1yT/cYWQWV1O2Ua4bMjJNzUmdmZbFxG9FZggtns9sKxv7YuopReyDqBy7WrKx5Ev04t6mNH/UkF+2cXuKBPrzadyJPE23GcLsCGwyp2nU+rEAtttk9COAIZha7cNFeS0SiaFLzhTK/9wMaJK3Z9n2A8d7mHHXNnFIh/rnMnJhzNJIuayW7dt0mIagyyXGYYBuU40/3kwRahO4Sj9NXXoq/Bg0xQe+D9fia/HIvSyxTYindohWNPk/9Hxd5LqgKS9Vj9yVyFF/PQWNcXOm8/tstBYBMq6B6PEr3Q6i3rc2MIrpjH+He7KUw56EWL4ZYNXGpdt5jM8O94RcTK/vhJEt+X++NE8BdRnzE+bDrUroiZGDP4Ynnhf8e13SgAVIO79vKBSkKi9BG0pLYuG+KvasU8hGyxvR4zqGewnuFwiLTgZwgzxyvfWKPBMXeaSko+EkmdDgWrj0TjXvITU+kP58tOqej+kf8ySA17/xpqdO49/9ixqiEi4D73VFm7DNqi3YDPEbonYZuqRM69WSMwVD+B6WEld+DzkHmI6OsYi+kjMGMQ7cqFHR7DYVWeIo2a7g3NCWG8sUnsrnHTbLPGmKReGzXb9wQ4eQgif
 TZwyrm+K
 O+vqkyF1mzAaffq0I+s+OmSGSMezj8NYO0Qz+IyFWSllwwpH4lHOnTsF+gDcNm7qcFa6vGtDmo6T3uXUr9FTSVNzWXr9p6bdEcsVSY7MyohB7RIfjH4eAMQ22LV99A54/KeM0tqt6+FadE16ff0UJ3WM72kmAkDRxBKC61c7Gv/UE5boLCZTPBMMPl14quPAQ5mlFgcTWTcvqYgaUD02thkbyy9qMr2kvmS4mwDLf0nspqiKexS0VrQZrobUoIHdPMmdZm7i0FbFA50sefollF41V3LmxhSvZLdD+ShTg8YUcN4CQM7bLRNMMB/Jm3xpp6/VvP4IjDoFFRbsnB5uZlD/O8lT6MFb6rf1vC2pAZNL1ZC2sd8NfHtS7Azm/Vb8atf9u0VxzpQ3xunZrCfm4VCxKhFXPw6ll5nNoIJi9i0x8td1C1iu9c6VPaDX2GyCTgAeHOdSuBoWyoyBN4CBCJ3WYe9Y3fNETJikeug8E/VA1iMiYVi31+8/3QMxZJ8jgg3pTrjQ+OHHBkIE40dWfS3mzhyVxdzOgY/4taVMEujxsYTPVc8V2EM7wSlvryx+kz32TjxRMGiITLtzqsKrPUivDPOZ26b6cOo27TOhZuTCSBIgD4tt/J4b1ESm1PLW3ZRNmoX2L7rKIQ3F2XqTWpfW/PwFC++NHyH2NpfbSwKCyv5L3Gn7h8YjTesIOHhsBKQecvJvn+olzJnt+tcQuGXqbslBGKf86blI+avcPcYbPeFfJT+kr+eNV59yIQvN5dj+DP5F99XXOJlXyj0IZ4kLmOga84q/HZhZrFW/jgzgSHqZTFvkaRz8EUISA+sM2nXzWEDk19UCu+Gs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 11:02, David Hildenbrand (Arm) <david@kernel.org> wrote:
>
> Okay, that's would be a 7.4 fix .... we're quite late and the fix need a proper
> thought.

Well, if the oops is reproducible, and there's a simple patch with a
fix, the answer seems obvious: apply the fix.

Sure, the fix may want an improved fix later, but right now we seem to
have two options: revert the thing that caused the problem, or apply
the known patch now.

That patch doesn't look disgusting. Or rather, no more disgusting than
the migration code in general. The amount of random ad-hoc list
manipulation in the migration code is clearly a problem. That code is
inscrutable.

That said, looking at this code, I also hate that
"list_del(&folio->lru)" pattern here.

Yes, it's on a local list, but when you use just "list_del()" that
doesn't re-initialize the list pointers, I feel you should immediately
either

 (a) put it on some other list

 (b) free it

 (c) explicitly mark it as being in a state where the list entry is
not valid any more

not leave it around with bad list state randomly and depend on the
list poisoning.

The other places in this code do something _proper_ with the LRU entry, eg

        list_move_tail(&folio->lru, &pending_folios);

or

        list_move_tail(&folio->lru, &unmap_folios);

but this place just removes it from the list and leaves the lru list as garbage.

And no, I don't think that's the reason for the bug, I'm just pointing
out that this is an ugly pattern wrt the folio lru list in general.
Other places do that same thing too - the LRU list is defined by the
head and defined by the state of the folio (I realize it's a union
with other uses), but I have to say that it also makes the code really
really hard to read and probably more fragile as a result.

IOW, I wish we didn't do those random "naked" list_del() cases at all,
and that it would be a much more explicit "this turns the folio
unevictable, and as part of that it removes it from the lru and sets
the mlock count". Because looking at that patch, and looking at the
explanation for it and the code around it, I'm going "yeah, that's
clear as mud".

So *regardless* of how we do this, can we turn that "list_del()" into
a "list_del_init()"?

Because no, I don't think that "but we got an informative oops because
of the LIST_POISON by list_del()" is really much of a real upside.  I
think we'd be much better off if we had stricter rules for the LRU
entry, not "oh, it's not on a list so if you get it wrong you'll get
an oops".

Would using a ldu_del_init() in this case have just made it all work?

              Linus

