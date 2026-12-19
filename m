Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF4CE60A2609
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 23:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tZahDA78
Received: by kanga.kvack.org (Postfix)
	id A4B2F6B05BB; Sat, 19 Dec 2026 18:17:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FC396B05BC; Sat, 19 Dec 2026 18:17:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EAA56B05BD; Sat, 19 Dec 2026 18:17:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6B0A66B05BB
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:17:32 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B51AA140E2C
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 23:17:30 +0000 (UTC)
X-FDA: 85562296260.26.6EA3772
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf26.hostedemail.com (Postfix) with ESMTP id C3127140006
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 23:17:28 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tZahDA78;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797722249;
	b=YwcfGmDYwHoFPA6ytxoIjsCKC8iLPhdMGjnrdK0mLr07LN7TLEcrqFeNTT6IrfCX/YyiCx
	yQnUGRTK04mWB4J9DpdaKHnEb8c2TpbK5EXGsa8RrvP6CfLz+Z9fcZO99TINowRzUBnmNx
	a2Oz7jNIfZtOWBAq+rSe0VqAi3uPBJc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797722249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
	b=3YwmaDW/pRQdA6Myd6MxR/YQRRTWSl121GbbjGs6td0s+TbXsLkcVZ1SxuMBv9e0X3qQnN
	GqNR+m1DAz4mQAhZquN2Oa098ageHhBYy84nydi9Hk7udRKVZiaRl2t0cdUWVPnXNLoq/V
	OSidabUHPvgSR5eizHs67p8CserfkKE=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=tZahDA78;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so27168245e9.2
        for <linux-mm@kvack.org>; Sat, 19 Dec 2026 15:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797722247; x=1798327047; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=tZahDA78t01xbpw1Qm2ToIiZ6PKmaHkhCLJ4HrYoAZNbQIizxLH3Gjk1M9FUVoH3Dz
         LfY3q5CTwFC9JotCkYv3MuL8Haf/3CgiU39sEwBdmIl3ENpk1iY3T2hT86cmfPmfhpkK
         yY9Tvv9LZLbvrUn84rXEgKljl3baKRdpmoJ/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722247; x=1798327047;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kox0rXpukxl34Lyc8MAPByTz8cpj3LzP86HHi3UpYD0=;
        b=h+Aoimg4t7wMalora44Nh9PBVbs7ddA78YLcuLg4JM5dUJtZZcBFIk4mJ7VnxsqwU8
         nvcG2/dfeGbYfWtik3izi/pNLvRChPaY78iGxnbPSzBu33fb9u3Im3OLiYNfdNGEAbCF
         O7KOIHZ7r0qB31FyAM53fLFRK1ziQ18oIE0LvIZsHjWULrJAZ2qZbbaPwURtWQNk021Y
         n0GzAHpfKbesXTLAU/vhgp5/jBAzPzb+MEPYX01UNpicpO2ENgI3g8Q8UQ6UpJBmlB4T
         8hWYKilye/w0PBJHQYrgYizB7mjWH5qyV8hi8FDfekjJXeVDdrtyhDJNMBk5MZdPso8F
         iukg==
X-Forwarded-Encrypted: i=1; AL+hErH6AiAeorpDQodY/tqgieZdCbD8a2GmbZcGQ0VUnXbkWKJHrDmjqvXDpyqUo+DGUoB0IqWsNut53w==@kvack.org
X-Gm-Message-State: AB4q+uFWajR440xFCjShiR0Y3a4Ri5eS/g0ITYyxUp6RfINj3z/BF1sp
	bH/gl3dh/nzeMeWQVMx28HaEM4a/C1cbwauwPfXdswpL5Iv3gjInMNxtxRijGn6cdTA=
X-Gm-Gg: AZFdTZfxled5MJngfEqRZQgTMacdktRBsqFa5Lv8me6G6Q8N0aOfVmWSFWWNQL8KSws
	TqV8dfN94CLxDgUNRou63zuJwtByzE6FGvXA6D/WortuoDpPvEtQErY02Xk1cF2otwDW8PSmKxJ
	EXSzed4lNYzILmq6icPEKwPaTIxEvpTFgGmS5nx+cPhSyCrW/+bxHlqtXBu6Nw4gPAVdctD2hei
	qjri5UldlUVuIOwBEEm+1MmQLBome80NJvbaz6kbtz/b4ce9yk3CcgSEMyMxXZEUjmR4sL7JInp
	5bnG68BsQqP7Yo85y6W8fjmgFbtyEHGOKp+wBfXO7GVKO5bBpuqgbnwoSFCzuyA/eDjSF2C/iS9
	7fcOP9zlNjPDoTKxR2lj4KtW+DSf4iMG80qPUEVnz7fpNJYP09qkE7Js8/Kg0EVifNep1z7C8uD
	xIxgz/FU5qg3vUczDHBgL0f2s8ANjWsvmiImmwl5d2a9AExFboFLmtK1dpiTKj+8+72246Lp0+g
	bTnzF0z+95nFor/HtutNKSM2mmlIB7MMy9QOz2K0xf8xabgsHe6k+xXKqBYAbOzicycbyKv0+DS
	9sMk2eNvD+TNftFwKsaT/Bi/c/UUdmRJIrT+Xbby9xzNPOY/+nJjxr9KHluhfqZdrw9qYNmLJGB
	vU9ajFGkoyFunneK65/XT4b1QkggoVGXLeXmVVJ0Rw+HWx52jCK2xhpi8bk9spUWodoMTA0Rs2Y
	XKi0DXm7brWPVcfX1Od8z2ROjtY0jXj6CD3bs1B1DV9RX25lGToxgR63YMOOtZl/OoQk0orPZRM
	J456jo8AM0DshBcz4cN0xDWD/WNPqqF6kCK
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr46763225e9.26.1797722246515;
        Sat, 19 Dec 2026 15:17:26 -0800 (PST)
Received: from localhost (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm4631665f8f.21.2026.12.19.15.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:25 -0800 (PST)
Date: Sat, 19 Dec 2026 23:17:21 +0000
From: Chris Down <chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Paul Moore <paul@paul-moore.com>,
 audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
 Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH] mm: unify get_cmdline() and /proc/pid/cmdline
In-Reply-To: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
References: <CALKnwvE_aZmP0jv60aLU1nU55CWOpM82Z5rftnre3vyV3ro6LQ@mail.gmail.com>
Message-ID: <aycQgWsj1dBVaqoo@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 6qbo8uxrr9ty9qrxyjd8fpem4qwbcwci
X-Rspamd-Queue-Id: C3127140006
X-HE-Tag: 1797722248-941162
X-HE-Meta: U2FsdGVkX1/y+nYg5QASzLwhO5SdeWY1lb0fvUAhgAfXg4UywTvU4IYSdpfy4rxrkGMsnya+75KD4jAoaQ4ifyLHKJTklFaDKWPvWOhT/s1wIcbZ6ZKbKhbY229qfr9o4P8UBPhQVCO4tlmwi/Op+53nqJvHwgvH6Ufektd70zf34zrBJjTp1WLw0UR0wJCAkbPkd6G0HvQ40FXeKy6QAKOFpVNxcHTqOeTzfTPi7UfsgtYw/VyYpUuYLAJceHY4dw7FSNIh+lHVRDkt7FPTiojvqNrZRjBfNECgAKoLUuQReADdC+VdD6O5phaymyeaK0E1dM04JV71LeskEkJebMldadbaHI+QndwUwnm5WSi6pf2R4lJnCMcRAs4sjTyq0xNMHC6Z99nRu0EB2XaRrPsNdMJzsJJ6VRdKzyTqtxyZqu3ckbckGlIJBeVwChzuGG5PsOtxBppiQU+vyA9P+ZAjoBp4xOAGky/PMlf6RCs5BRkWRZkON5z8dq0KAfY7Lse71mgwtcWb/PWZ+3LxgQD2ru18m42WY//0JXFhy26r66ct3PsMCAX91KMnOmPjdjkj2MXlbxXvBxCqbXbOLXu3hgEGza2HeglafzUlN4AUvb9inRf25m18exhB+KT0AM508E5GO5PTBzZ27slVU2iSahV1LCWzaRk+7jvMsJZkXO41qAhR8gKJOn+FD9uq7jlN4XmrrxKL146KYibsu6qUgFfep81YMLGllGHCNkfWbN1IUsSTEdqgyPvdnUTzYczw61CaHXtv/bun3QjyXE4IC3XQ41I8dSxIfEaeBLDId/3gypCavZedCV0OT4TXB5YBTPrQRF6Zsdd+qdXnFipNpJnawM0xCAW0hhAxjIWrkp+J/oEeS1Zp4qPAHA9YcYnzEgGOjAdr4BIEs7/kb3A+SrkCIRX06PYgBsqJlv0d945LJsFakwh1kMTBA5lsfmbz5EgYBCljqEKW4Xl
 ohk4Fugg
 VdKIgDvlZXIiFzmVfHgO1hUtZOP08OoKh4zm2hc3mwjGGTcCxdBHRJgQU+LKUTEuyLFVgg5zCSkALo5XYMTPDG+GzMcZLh2H6oyYakBj6bocHKrAflUO+KNwTEfcU10vcHJNoUq2iwE+wuyNQe9pLGa6tWp7FFRhC7NXJGCu5mxKbH8nXEn2kQ4r6lu4Psr2CpeR5FZTdUuOTTOZyQlsEG7xxJbuMoDnDBcZ6Ke3ZDPm6RT3myu5IJal/oKjcZPe0UkTd/eoZRDegIYoUh5UAhEzH/RUGORUVL52P7jLIclORofRtBJyiOxFugNLV/FDWL+IyAL7fJ96RYjFLv4nWWHpCij8pnl9QqUVCVCArTWOanDrfd1+EQ/zJ2joXWQJtN+7LQ5O+jfkCZw/ffMT7ynXcalunnhhfj51Z9nAxRbpXRwAGU+JR1ZOMdnSNfEkdKaBdSIbjJhv4Uf7og/2S/D8YJB31/LfRbkUcPGAZ+1qfWj0kFReAoeOHC3hk62dehy/KF4HaF/XmEeUMT+Hm36C4ky9ujeMdcZKm+KXdhOp32VuUz8lZgH+Ks5/pQW4FQNqhdDHFdgKwUoizW+ZRdhxBETE9JPf0Bm2KygAEpU0FsBsCR3M1ct6pq/U+SQJXPqLnDQO4LMFpLJx5ZYt9k4arHAmsvbtGGbg+T9ufL6jPc6OoBbVDxYkcjdXsN6ufVZnnOaR8CsXZUAbi8BeceSzHQ0qZmRsyALQnsUq6Kt+HnO6Qf1LoES6wujvx4xFP6ZJiUQm1vL57MByKL7Mih0g+2aCYgPO0pdre2yN2ep2Ghe1e9Jiq0QBQvA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please ignore this one. I've just moved to gmi [0] as my send agent in Mutt
and it seems that it for whatever reason ends up inserting random line
breaks into the patch for no reason whatsoever... great!

I'm going back to SMTP for now and will resend.

Sorry for the noise.

[0]: https://github.com/gauteh/lieer

