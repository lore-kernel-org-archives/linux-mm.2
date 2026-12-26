Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 672B3606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 22:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPqqNx7T
Received: by kanga.kvack.org (Postfix)
	id 5E55B6B00EF; Sat, 26 Dec 2026 17:57:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5953B6B05B0; Sat, 26 Dec 2026 17:57:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 484686B05B2; Sat, 26 Dec 2026 17:57:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 219A26B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 17:57:07 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4AA3AC03A9
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 22:57:05 +0000 (UTC)
X-FDA: 85587646410.01.C9E5565
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf01.hostedemail.com (Postfix) with ESMTP id 62D0B40009
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 22:57:03 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UPqqNx7T;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=olsajiri@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798325823;
	b=beaInurP5S4sJPGH9d8ZGPvqwjNIaliZJ8LZX/BDW6UhUSSbtXH/PpK5XQQCjt33qUVj8Q
	6M8+PMDwuB9MZl/b/DHqiZsEy7rgrBuJ0THm7mENwGxgezqESgA5P/6oU+r2vfItJM7AXM
	wjY20iURmjXQnb6ZfdlqWCqY/A9z0No=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798325823;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Xgf/GvkDjdROWYyoos30b+3vKc0mwR1/4fosxTihj4=;
	b=rahmeEClJ3vE6VSDy9kINdv3wrzIyUI4TLmpv2mSdinv8ndbOvl5HzwUuS6gFvISHI8wfN
	JjnBR3wbNs3JsLYh8YD9oiAG9OOA/Zl0r8AmF0Z5JBgd4pDOoa/oyatMWKOqKr5a/9Top7
	OyzX7lCdjn4FrjbQ22gPheHQVkENOrI=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UPqqNx7T;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of olsajiri@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=olsajiri@gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26826825e9.2
        for <linux-mm@kvack.org>; Sat, 26 Dec 2026 14:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798325822; x=1798930622; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4Xgf/GvkDjdROWYyoos30b+3vKc0mwR1/4fosxTihj4=;
        b=UPqqNx7TIzbILPwrsr0f11RhNpgOaB+L2J8J49hfKtopYKEboUwJOySsjknQrBqHux
         VjvfC+LjEzb58SbE+SRF6I8bA8dEVFUaoPNjpYgrQJyTinhc9jLQ45f3X1EtBLgSxz2H
         uqjjKpbfFc/3tVX2B8Q6RSgR7cQy6DSrjrsIIjhoYMwnKpY8BGzsoRWo0oowr1P/cKQ5
         ntbDR9cnK6GjFB40rhQwTGrxrcFqJcDgbabl9NWUU424nyoTqR5feQPX/l+O1btT4ONJ
         jlOQf66CGJmWrsOSe3aADYva6/ETpOHbA9vqas3Ass5n0ErZrhPObByj4XEtpTVREFYJ
         qO6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798325822; x=1798930622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Xgf/GvkDjdROWYyoos30b+3vKc0mwR1/4fosxTihj4=;
        b=unfjmKctatk2zzbdC8sPPVMhMKj1ShG/uhoTNApeA52O9LJ9YtHCdFAaxhsAotCLXL
         jOdiUhjgWa99pVaKi/bxZmqnosLxV64mTfKTIDxtjHZLPEhiQCDfOR3XCStQGyqX1JEP
         paL8kpHMEI5MElUQ+BVf72fH+kBNJrP7V9MpdN+rWjDvh53Ma5X6+rlIIQv0z7hl/Xnc
         XUDyUjT+oGwVfVW5v6glXFVcK9Dh//ulMLRlnjN9GwXOTjgtFidNkGfjkMM0PWyNwyIr
         bXvaEtmYPJv5v/fwfJ/f9K+s4+dU+CLhfyMos8md6A2ltfM9PdwyuQfn9ax8Gwcf+anl
         u2tg==
X-Forwarded-Encrypted: i=1; AL+hErGvmkFiFui0GDgfF2t3Se73G3R6nbBPGXPBmmtC7Kx7FxWbnMWc0r/yuiMsxm+BENRaDM6oJr+9ag==@kvack.org
X-Gm-Message-State: AB4q+uH52MBKcROS7ShEtUL9Fply0Jy+osy3LS8RBvu5WpU78LbB/V/y
	/oSTZekICKyyCDg5wRfds7QfosqItQNpCqU2rf8VdLn6T3Mxazyn/2KW
X-Gm-Gg: AZFdTZd77cmiw0AwmqQkzTZl+hm8c2l+UbwWLn6xZFUGWwgRMH91OFLUoaDkd9pRLbb
	k9zLZ9QNC+taxKWd16a1GqURFqB8v55AuCypZMfqI60L1LaqZl7wtnW6goYnFpc+LGRg5bG3Xjm
	Ja8w5wdoVTbsWJVhp+UpD0IsMVIQrT1G7ls7iQ5EBB6YGEisnoTXQZAszIHX+FXh3xJ7XO8IC2h
	JUyOkywlH9dmh+DrUZzcO2/s9CjDw2+75f9JSmenKYJ8GvKpoCGxToItfuZlPA7p7+TnxS7bGO8
	yZCF0qg4NULkOA64xNZNPuLZdBfWS+Jb2I71xk365NSjpw9xNja5VOx6x4vKOzO7uELLGjsQVza
	a5ZvxaiZfyribLwjA4LiudsFOUpbm7o3ie5ECUJiweVserJdWFUDO0XoMbNoG6+PMfDEuDCIMaa
	vvSLkF4F2h6KJF+YjFRC6KKOne/co+P9a4pwIE5bSqYzV193yLk9EchQIKfiJIKBw4Uwo7o2Wr3
	ujSX25CGkHUPn9blaH7++6w9RLJbnvkC7Q/TdnijE0+LiHyd3M3TfUKwzl+0WOa3/5DTRop5YMZ
	QxGPNH/SMj8mEAOejkzjooz1eNVATXB6vhNRQg==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr201464075e9.1.1798325821644;
        Sat, 26 Dec 2026 14:57:01 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm418420945e9.4.2026.12.26.14.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:57:01 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sat, 26 Dec 2026 23:56:58 +0100
To: Chris Down <chris@chrisdown.name>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azBGOkzK6Ekvuheh@krava>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ay_cEM8Cbzp4j1ZA@chrisdown.name>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: j9b4awtsjnaywno7x9obdgwtj1ysaag1
X-Rspamd-Queue-Id: 62D0B40009
X-HE-Tag: 1798325823-953148
X-HE-Meta: U2FsdGVkX1+WF2B3LfYiCf/285eV8lsD9IEAAhtK2wBoD7jk9/8fi3s9iewIMc5WRq+HkOyutPVEY0ULTF+bL5UrxShTY3OeJc3XbFVEjF/00qTl6hwqaPq1SlnPU6dzMkWH6eIkjEt/1H6phBk/Qnig/WVPuUSUtvFg6krUi5RVh2yS5RuQC1j28FwsI7jgRFURpoY8E52NgUfvoWcLQqoDth8mP42YwbjjAUTZYjt9+vBnSoUTEWK6Kt6D6FoaWtCm0ytegF9oIlD+bZdzM233FCv8kQCGJrNE//kRGlHlXaoZP42PkJ5b8gctO+3BwPZjSD1X65D4Cp7+0QDaDffyZ7XL0+95n8izv6/n8jAnVm+QyYH3EX81b0Ss2H+u3RWubvuwvekDtx0lpih7/Y9uf6mT7sc0sDhx4d3KBkH0zRauK+c6Qbz4sPnJaxEbNUqHyVKmfMhVUlHkHEMuKt2bYNHmZaaaQAukOAq3OWuf/7pda/VDuexWDgdWW9RK0ebuRDNW2EWaMyrCUUdICB1+Pys45mkt+Cu38fgZ9q9KdnmiBZXzuTnbV2o/na0o7wWml3no+VTsdYIsag93C+h3S4p8nYLF6KDR7QohqlfR0QJ1hVljUi+cfZnxYZ5F2VPmncExQg45U3Q+/1AKtS64bJirVW+ZHq8pH486T5JUyO6yGaM7JQh2q+wnSRWdSLhzyeMZaZS3KH8q1AQ2uD5RCdw3LqBsiwaWb0IOjYJ4eT/Y8+vkw1o7ObKXJAtORz3ai+aZCncm7d4+/aA+Ire+edn2TrmiOOoE9OCztbKMxDndHcIohO5NjwokDSadhBdqOevHRKzaTZrYUWp8rzxfsJAyyBQTDrvlrL3dsb7zgV8LHZTMm0i8ojdFtOImKnhrX+1vDMhN/zEiMh6j66Q/AN3j7bsUHSbcyQLwOqdYZV977NsMYPDeZLEy9cSfK3wSf5CYyMLIgkcWzeo
 7T3d3BwW
 HzCvjEGDkWvOEoPBFQqVawQB0VgmeCdqBOAdqD1azyvWH4ILXWUunWyYlo+taWTS2Gj71yZwqAn01XHLYVHtdK43I0scfw77lB7aZ3yI53v58xDY9T2U+ipJp763CD/AAH6DLl2MSamECkAVjW1wRdR1JATXZuVfxu0RDt130FC9sgu3T69037pxqKN++HPcVamTXUIuLTx2eViaXlWBKjcPcX767+Oct0Gv0cxtqJgVZmZ3HoaS3YLZtggrGxrOV7l2XOllOFdk0eexzi1dW0IIzQ7fNGdYatL9g7iVMbjGglGJ6QJxP8PgAOY7qJxs9XS2BH4dcL4K3X2uA9+UkQh+Pu6eerJkP/Sdqh+azDL9pBMZJuyBM4Q8xwRCtnHPYSBWacYuLZ2yjIvwVXhvFRE4x94eOPy2x/pdHiZALEs17rxekHGo5AwyBPusVzL4yIfvF9Y8zp5J8+glZxxPn48rX5zQ9NZdBAwO58YXqt8PojWIRmoQrrDRrcPeP1s1xe5otogWbIbuXPKslZqLwkIcDDYqSHyZChEDBrjGbrpLj9OjAiDXONWPm8Mp5CGmPlyNHmC7aWbYomFlHEixpaqp/eU9JGPwrSf55GZRwVwe/0T2ApNlbegZoUFUfYwcJWVN0Bgk/4Dga1RHit3mEx/PNBZLfmMtxIBZQMymIlDr6tJhMWKAkj8s0XIyE99KzHqvyaMOUF6o/iX4P8CRPKvquJygUD2PIJuTNfPQoc6WvEETC+/ro7YbGS9Z/XA8vC7Lfr/zL6Na52VkfqCxnRmHud/GlIssEG5Uj
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 03:24:00PM +0000, Chris Down wrote:
> Hi David,
> 
> Thanks for copying me in.
> 
> David Hildenbrand (Arm) writes:
> >NAK to the usage here, please send a patch to remove FOLL_FORCE usage for 7.5.
> 
> Yes, agreed. With this a program can overwrite the .text of the process it
> runs in even with proc_mem.force_override=never :-(

hi,
I'll send the fix for 7.5, sorry for not cc-ing you guys directly

> 
> For context, FOLL_FORCE is evil because it ignores the protections that
> userspace chose for its own memory. Or that is, things made read-only on
> purpose, like .text and RELRO, can change underneath the process (think
> Dirty COW and so on).
> 
> More recently, just this merge window d0c30c99c3a9 ("selinux: require
> PROCESS__PTRACE for FOLL_FORCE introspection") closed a hole that was used
> in a remote Android exploit chain. As such a few of us have been on a bit
> of a bent to remove it as widely as possible.
> 
> Jiri, I'd provisionally suggest the following:
> 
> - Make bpf_copy_to_user() a plain copy_to_user() after a bpf_user_mm_ok()
>   check. If we only drop FOLL_FORCE then it's still a remote access, which
>   ignores pkeys.

ok, we use current now anyway

> - Reject PROT_EXEC in bpf_user_anon_mmap() for now. Programs will not be
>   able to fill an r-x mapping any more, so otherwise people will just ask
>   for rwx.

we have a use case for executable page [1], uprobe redirects
replaced function to a small trampoline in that page, which loads
the new function and jumps to it

could we add mprotect kfunc instead? both mmap and mprotect kfuncs
would reject PROT_WRITE and PROT_EXEC used together, bpf program
would map the page rw-, fill it and then change it to r-x

> 
> For replacing functions, I think we need to have the code ready before it's
> mapped. For example, userspace could put it in a sealed memfd, and
> something like the bpf_user_mmap(struct file *, ...) that Andrii mentioned
> on v1 could map it rx. How the program should get hold of the file needs a
> bit of thought, but.

is the reason for the file that we don't want the program to write
the page before it's executable?

in both cases it's the same privileged user who decides what gets
executed, it either puts the bytes in the sealed file or loads the
program that writes them, I'm not sure what the file gives us on
top of that

would the mprotect way above be acceptable instead?

happy holidays ;-)

thanks,
jirka


[1] https://github.com/olsajiri/shirudo/tree/pr/jolsa/replace_trampoline

