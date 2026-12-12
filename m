Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 759EB606A329
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 09:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfFF2WuA
Received: by kanga.kvack.org (Postfix)
	id 9983A6B05B2; Sat, 12 Dec 2026 04:27:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 949266B05B3; Sat, 12 Dec 2026 04:27:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 837876B05B4; Sat, 12 Dec 2026 04:27:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 137326B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:27:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8F4631208BF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:27:05 +0000 (UTC)
X-FDA: 85534802010.23.653F03B
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf14.hostedemail.com (Postfix) with ESMTP id A3AAF100012
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:27:03 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JfFF2WuA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797067623;
	b=3yJNnLfIW0ye+CsWFNbS5oP0hwl/uqQJWN4cIUUxtnJ1SoX7Ac/kb/5h5mprJqO33ENE0K
	PHEkz0B+7aq3dlDwTgNjMEKocchoWlRhljsWrSSdJoXG7tY6Mms/MB3NZKnf7oK5TDc16d
	8JZjZaEcTL0SIBXm2BwpF+72fWmKDR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797067623;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
	b=kkf+UnFzLr3mXm2um8BC60vfuqkj25xqG9VGeXDKFsNF0lACk9hOlTxV4ItDj1+ns0I814
	P1d65b1avb6Uigf1esxMutVOEcyIkqDioGCV3CNyg9AABMzbfVO8SGFAXsUgglf0T2OWuR
	JwUE2aB1UAFc99E/hwb7vuTPRJ/nHsE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JfFF2WuA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f1a4443407so7650735ad.3
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797067622; x=1797672422; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
        b=JfFF2WuACA8ABQs1qYN9SAQNBgZf1qg0VLFi4qzEpGQvCF5ealA5u0hV9f3Qaqe3BV
         4Kx8PgZ+F2M6+1nWJTj4fNDuCT5Sk7enRAqys1yWsWfN+IGBdKW1sra3BSvRlSR1CxT4
         /3kGNx6hmnk2iSMp/CqqzBkA9ArVyWMIhUnkHLW646TVLAeD7g140dcyeqfDEwmFA1X1
         AK5Q0UIVjKRgbYfJ1l1L+GKCYus63E5GWNUSO9ubdAxe2rO1STyTt2b6eFQCxO1cJSHX
         8CYvv40toqrVdkNZFDfcoR9uHCTmYzgVYroHxhPzOFCzRRPu1s08qqR1jGP4pCMl4HOX
         bK+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797067622; x=1797672422;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t26g/UdAl2h1LReUrup7Xr4G5JiZQ74GlWVdMbD3qcU=;
        b=YXg20//mwGm0ezFhNw9gFKRhWva/MpuwWgk+nxBVlAhldoO69noPLabaykQoozgEAC
         LeyXCQJ4oeCy1L8A+3IKppo6DLqyj0g8NuOLqKD1QZ0ejFLrlqpy2hNAT7+4rbW0plZt
         p+DPOs1hPdr3mY9emmbSNePxC4x7qijMQcdnUuFe/wJ2kFVyKwLYnmC97X3KdtNIXOk5
         HAtf6WMzBpt4hA3PMOi3ykXKC57VUa+bhu/ZZCVM/E5Bk08kKt56B9ojijlcHHZCTptw
         /IomjIByF74xBN5vNeE7vjsG0UG6XYWK+CEqNmdAQ0yhv9UF6agr6jTOk+yNbvkxtHjA
         laww==
X-Forwarded-Encrypted: i=1; AL+hErGA5YmQTUdiszaqX9EYuBrXwBDzt92GJAngSePUm1xwnOZUjBBpAFV1kJi+uqtVqZuVHdQnB9e5fg==@kvack.org
X-Gm-Message-State: AB4q+uFsnsSM7V/VZPI/On5l8EH08e4n+5tNWMZTzx/hM8OKLAa0zd6E
	WXqvl0bwM8NVgnqWFRwdl+0HaeM9dpjGsO7VbVXiL7sXOtZcZF203FJ1
X-Gm-Gg: AZFdTZel22DVK2U6AoHaBRi7I6b1QbImg6B5WsXLHmPiuSV/RZt/CGNBFEHYsZyio2+
	Dd+bJR36ZpLXyg7IMoAvf673oAlkBswBlKiGFr4MeRVneF0SUjYPU/XYmRVDdm9wqa7ZlWgCzPa
	BhWFSDqfLo489fdLLAncpoFBp3Qfs17WbbhGF1fChg8qvqLThSUBsvXkjncVt8yV26LfaEhiePM
	+KttsuJcXSZjotUsDfzmEsuJtUHVKXfJzalbLNnmYqZwPPeYo8uI4RCl0eYlzNN7fDRmx4qc7uE
	MF48SHa00FFP++3M6STXb+l4TbKgN8dRma9mnxCCFnH7A9OqmpjLGInaBKh4JUo19QiYHZY4d56
	x/Lfz430h/qZQFtzrIJ5A2mg3F/epxRu3vg2dINHceJEJdfyrpwMld2T/G9yJE/HL7TcwFCtxtz
	fNBOECwdDifoxC/fohNd/xpkCK/CgeDl31fH76Q7QMrqR13OToHvnZKelnmTW+JVWwXC0j+oLIL
	c6xyAhuQ9ew/jVBDWvWTnleZ8hYKUiWqgQd3k+rvvP3EjY33Gi9fZuUk+z+19KwfcMyMX2sceKZ
	YI+DYSYKbmFMnYXJt8C5i9J/aBBCnULxXqKzDph0xW6OFfQXKSWG1VyAp7MN65uJQKsAw3udF21
	v4TTXcOk=
X-Received: by 2002:a17:903:4b2b:b0:2f3:e984:8a12 with SMTP id d9443c01a7336-2f4a94f2111mr3994495ad.47.1797067622532;
        Sat, 12 Dec 2026 01:27:02 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.13])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ade703bcsm2242515ad.56.2026.12.12.01.26.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 01:27:02 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Kairui Song <ryncsn@gmail.com>,
	Aveline Noir <jm5905938@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Qi Zheng <qi.zheng@linux.dev>,
	Wei Xu <weixugc@google.com>,
	damon@lists.linux.dev,
	Suleiman Souhlal <suleiman@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Yu Zhao <yuzhao@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	"Liam R. Howlett" <liam@infradead.org>,
	SJ Park <sj@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Steven Barrett <steven@liquorix.net>,
	Vlastimil Babka <vbabka@kernel.org>,
	Barry Song <baohua@kernel.org>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
Date: Sat, 12 Dec 2026 17:26:50 +0800
Message-ID: <20261212092649.40485-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org> <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 8b4smmzjstctm9xha7i7ep1jcjbaznhr
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A3AAF100012
X-HE-Tag: 1797067623-83235
X-HE-Meta: U2FsdGVkX18Szm2hkEKsUs7/wQT3Su1PpsCLya5cCmSjEDd3arOhfn8pr+EezO0vhkiabmijixSh3rgk7PqByw8ZmH/VC/MO3fzFdYXAn7gc2TTuE1NecBOKayrsZEquLcJP2BgEsp/f0YEO2IAOq57Bf5/MTApyyA5HmL6rJim/Qp0LDROw1PT5ouZ/27IYg0O6yKuaWL6MuowUslt40YvLiesJiPcZe4p5QvelGmoKV0LjKt4ucE3bl2Ui6FnkuVo7VBKGKBgEihamIFpfLB5hI4Ryq05kzym4drBHEkByjdcxnUxYZ+LNfYvTPavKSxeJOk70haTYKtr+zTq9E3M/hr9T01/5dAVCRljQEV7mDLhV1M5jOK0C5TGuUzLv9FpptnlAwS/g7ZPotC4UX0oaWQoDR1LQcEUwdJhPs+ARa1P8Ndyle+pDCpl9cPkVtjdgp+Om1GtXaxyaTrT2Pktw2UPYHLcbLGELrsXubjAqKcGihhOz6TrESrYqxH3kGL7dv+ZTCPkJ5PzuSjcPzBCUYB23JfRdx9FptZjOboU0Yu/AM8iobI77Shi4cgJ2kFD+ShWIj9TMGTDH58lVal7kFHXGE8VD6TwhU+P1gyP8q5Ls3vjkF+fTezcdoXAq6e3UrmdgbzzxXlPmOhOuwDym4iVTL2f5yJ9kuiWGebu9El8DfYeqQDm0jfU/qSEmm4+pqJzFSWusgil85e6tzAX1FpCWNwCCNqtpLbB45xEhRWwepMA9TIv+4D3WzWI5Eq9sUT9PYpGeH6VeaeZQP+zIOHkEHTwbMyLmZb5OmIUnI+anfzCOW3OAshuKt/yXYNH3twA+9LjGscFX2XR6Fyu4JHpb3YrxBLmR94rV5Ywr3Y+VzeIHS0EiUibk61PhErObPPcHTGvopJwdGpcabwI4WvZfrL4v+2FFmL7+Cxy6Ib6SGS+bYjgW63cGqRd6HKXyvmOaRo2Lhso4BIy
 TGx11XF0
 DnWb4U/g/cQfmcEGtzyFR+06gimT+w+hJLpmQ/+EK3CQxdies7eNCZk7IUN5ugcuVPfa77PK09+RGVfkmW49pRwuIIxDWXHUir3YWoftnFm+Wtag3JUFiwk+CNZwjyEne0UEESHIFQ5OAhmLocVQWS8vc4YQKrFLCu8ROn2njarc/hH2349Q7ednDgbnQ5JII6DJT6oXwN9DSkOQ0hXJfdRl77hnoRX1nU6ItpNOE7ulzdvOJykJ16859jitLGH6+GzkRy8ie/hvvGUnnkqm+RPx9r1tvMUxE6erBMnTHB4PGjG9s6KjG2iUD9I9Doe9Vvs7YxiF2d1RYoT4EROUi93SBAr1/i7xnzbBNt/nJtL2cSv4H5CVA+NHga6+7f5FcNUU16WJdBUES5ssEoZE7jBi9fGXKvkc9lfCF0jMWXAXXBs5Sp7UbeFzGal00rkib3y46aOfzOYBe71m0mCl3a4tH/vkTH8tJZ/p8vSUwrTECurCnieM9hHbeOHc4I50QRTUhPG/OeQW7EnLBf1uwhrZse5aY6YpbpeCKxu2hHG5zg6SkqKP7m70NS81KxR3mcdwcEhRSgvTTYB3eiUW7aiZxzeFE9iBnXPDgOU+Ay1I6FHk6Cgy524eAYsrEO0dVASlVergFH+HeStU2/4bodwwgv1N3EbH8ksBuYF40Bb3PCHk/vCq90UQFYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui and Aveline,

On Fri, 11 Dec 2026 02:27:03 +0800, Kairui Song wrote:
> Hi, Aveline, I think we might still have missed the page table walking
> part?

Yes, I reproduced this. The walker cleared the PTE young bit but
left PG_idle set, so the idle bitmap missed the access.

As a short-term fix, I tried clearing PG_idle in FG's existing
cmpxchg. The bitmap then picked up all 128 pages I read, without
a separate atomic clear. I can send a small follow-up patch for
the walker if that would help.

> I'm thinking that with FG, will we be able to simply get rid of the
> idle bit, set idle will be just a folio_inc_lru_refs with a special
> flag as parameter (lazy promote that folio directly), just an idea,
> will that work?

Longer term, I think using FG to free up the idle bit is an elegant
idea. Kairui, if you're short on time, we'd be happy to help with
the implementation. We can also review and test a prototype once
you have one.

Thanks,
Lian

