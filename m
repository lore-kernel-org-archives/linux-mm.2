Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 61A46606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 00:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ikCKmjCJ
Received: by kanga.kvack.org (Postfix)
	id 641D16B05B1; Fri,  4 Dec 2026 19:11:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5CC146B05B2; Fri,  4 Dec 2026 19:11:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4BA7D6B05B3; Fri,  4 Dec 2026 19:11:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1480B6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:11:18 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6A891120671
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:11:17 +0000 (UTC)
X-FDA: 85507999794.03.12396A4
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id C0D0D100007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:11:15 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ikCKmjCJ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796429475;
	b=6ULWonXpUZWZ9P4sHrZsWt4KzBqg3dFbdy1xMzUe0aBTGL/MaW7i8zx7ghUGnDotL3F2uT
	LEOiZoi6Q4NlzrRxtT/qj/EOYTOMjdYGOcoyuI7Eei0+D0UfQAqk+8+JHru7AVATbA02g0
	SK509bSnjPlsSEw27znIn4HEQv6ufPw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796429475;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=NVFg4iLj13+KWNgDxtnob/Ka9F1RXyOubFme4rufrrQ=;
	b=ralAEAbMT+NfNzB6Gf5abityFoYdPzF6X47gWYTT/HDUrLakKasXs+dAfwjB2Ry7zDhRAs
	+kbtwJzswzC15EUUyxCIcpt9Tt4J8/znaay8KA81LWwR7M8ROikcfvfTF5X5weCe+oubiY
	nhrsN5+0zoliEEZQYlukSw5BjtkzjjU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=ikCKmjCJ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of rientjes@google.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=rientjes@google.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f048bc09d7so20455ad.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 16:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796429474; x=1797034274; darn=kvack.org;
        h=content-type:mime-version:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NVFg4iLj13+KWNgDxtnob/Ka9F1RXyOubFme4rufrrQ=;
        b=ikCKmjCJOVuxSNtbNm6bp6x/gBeT6L+NTvyKUFMMSsuEydm10UI26szy59J1rxcCA+
         S2Xfqbnccceo+Dcy6wAJgWHXmGhOTe+TSl6KBH3YzF0Yu3ybjQB++FR/dsVeO8dOv42n
         q0RVcyx2D5FCSY4Y/an4+0Y874fa6+owMo3OEbW4x5dupnE2L/1oFCHvLq+hO0zVnsKp
         bXwh9Pf4ViCrnh3blI22JWGz167v+WRl8ZT3Lb4hy7ug00l/Zn/8ze2JFF/6WZ4Zn9oz
         37nl4bkJ64aHQqEd9DEuKdYvnx6ifB1qnIl34wKONYXOYXO8lLcti/GlPzmseDl9pI7E
         B8BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796429474; x=1797034274;
        h=content-type:mime-version:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NVFg4iLj13+KWNgDxtnob/Ka9F1RXyOubFme4rufrrQ=;
        b=aEO3IkVTfdpK2FVZrt30KNcE+tRYO8ZtQFscf2KsXR7vNqUwT5jZ89PIYLrefu/y6t
         +ozFU2hqfdJkcUKJODI2pb7N+VqJCXNIy5T99EHxkvjoJmRgVgF4qOfgMrZxj9um2Tl3
         fnup3RkC87nAU8h4IfoCySBZPcRu0BUzCy+CYLsTwOBUQJSbSgyqnGpVCtQnv8eeLCxi
         5V5H0HuBMg/xVtdQS5Lh64/vCMGKJJp3hJalPOxkNkkJsAW/1oBUx2BKJdVcQr4u+p33
         FgT+zkkd4N3N8Ywdi9JSRBc7j+NPTDsuD376rq3QaevWiNXxDjj1vnyGE3pyp1RN4k9C
         zXwg==
X-Gm-Message-State: AB4q+uGdd5DFLiElQhkoEhCVcL4eAjw0kj1jfxEiZJZJ/EJQ+5ktj3Tr
	df7PVycFXRoeOwkLLeDjGHJ6s1/4mucBFbngEd5Y4uCFU09QXmWkyF/4cHnaeaIwxg==
X-Gm-Gg: AZFdTZe4Zaxgqz2sHQzwh/me0kGjrK8BbfVbfxI3gCmFBRDz4nbgz0YBvfYYewFqlX6
	uUNbbeed+AAdE6m445NjEaL0uaTpyP4OQRVQn9neslO40UCdLH8w0p3+MTuoQVUMZJkMtwRIrZq
	/o9izOeuN8RvWOOa6+tDyZauChsW3v1qPjbfdHlorfz/cP9drGDM9IeHozeD9aENfG3RzbJw95S
	I2FWVwwSXmpqY/uw3pMq0mH95B/qKhm6QinsL7zDUD/e6tFOt9IXj6nTFuhgrlbOnGqh9fc128J
	AnuS6u+5koBqhm068pilK+7ITVhspi9RqrVKOWPcXK7pzOTcYuQsKYmmPBd9EZdVnIbCSdltpZw
	jvQ837YCfBOXonS60M1DOw1nN6fn+JA/s5OO1POzzo7XX+SpXx3sBT9Z4bK8KnwbjWyhcgB+0fk
	w+oNNrDoMnVrDLtouKPhPr/w3Tc/YrMuEzZIX94qJvRiHSIrblasRjAgwpJp/9iOkqk1wGIo6gk
	S7o+6hVJhqnVNmbZEJvyJ3csk7nwLieHPkn9usqwJTRmdEpev/bNUay0x7brhO9V52c6L24D7p6
	Lrq0wDVp1YRUFmX8l+O/gqY4spM68593cey3qgTMpx/0dbrurfGU+4aMZmOoQfvPQbpluiEGUU/
	8vFS3NyU8gCNrHc0psPjorocTbmikizeh5BCCxQMHXNG4WvVCl0nmGvS3FCRqDwiAWXr3A3DdVH
	5fIy89UylthyDlMc5mf8gi/Lmrt9hb+zLPCc331TcZDcjX
X-Received: by 2002:a17:903:1a2c:b0:2f1:b871:ef87 with SMTP id d9443c01a7336-2f1f4d7d74amr517175ad.29.1796429474065;
        Fri, 04 Dec 2026 16:11:14 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:5d86:251c:ffc5:f3b9] ([2a00:79e0:2eb4:9:5d86:251c:ffc5:f3b9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fabcdsm20019065ad.17.2026.12.04.16.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:11:13 -0800 (PST)
Date: Fri, 4 Dec 2026 16:11:12 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Davidlohr Bueso <dave@stgolabs.net>, Fan Ni <nifan.cxl@gmail.com>, 
    Frank van der Linden <fvdl@google.com>, Gregory Price <gourry@gourry.net>, 
    Jonathan Cameron <jic23@kernel.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
    Raghavendra K T <rkodsara@amd.com>, 
    "Rao, Bharata Bhasker" <bharata@amd.com>, SeongJae Park <sj@kernel.org>, 
    Wei Xu <weixugc@google.com>, Xuezheng Chu <xuezhengchu@huawei.com>, 
    Yiannis Nikolakopoulos <yiannis@zptcorp.com>, Zi Yan <ziy@nvidia.com>
cc: linux-mm@kvack.org
Subject: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Message-ID: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: gpjmifhs6zzgw1p3ec7nagk5gydi1z9h
X-Rspamd-Queue-Id: C0D0D100007
X-HE-Tag: 1796429475-170944
X-HE-Meta: U2FsdGVkX18L2mvTNIM25gBRvhx/i20tIKrYRjcIoVd+qixpa4l/IeyChaiIjxzjKy1Zh0f5zA7bwu1g/autoHixmwZvEf6QOuQOBu4WBcnUZeYoPSVm/qfKUSoPupYj8G02w18/yW08PrqDuuaJGA+Vd/VyUwpWS/8SEXM6hKnWjI8KUAEZaNC7pOlRfhq9gM4rH0MB2782+tJN6ZsnMK+pWcCdClpPOflWQSN7IdIdMo9VAsgsF2hTm4RSgWtZ+VeBxYQozvE3+G6rLS+W/3Cl84N03DWbAgC6OEiaH9XUzbG+MWgXnbCQ6JcIm7DiW/iKpHqtV6aLjZrBu5qz2KqyK+aRLdVy3GCBgSiraSk+3zpcDbGTjgyrAFUhjux5yYUweBPT2gjJxeQvJLKqPrIYFCJ3javXLjHdPh0NOtB57cLaZVd2EF70zZzdL2ReCFIPQDw9V2GaurpltmH/HZAexjbwmXJ6RnTqBaO/kf71GqIn8Y9WFejaWIZqI6qgfr2VBYcqEJ0I/0KgYeYnIjO9AbPJ+bTh5XR3ma3TqimzzArG9c2JqnraomXQSprhqPqn75edwkhhSdUNAb5jMz/4qrWzPEp5YmJC1rR42P5tE36z4GqJjldctnThPVJRYuyThN96NDpA++B+S8XtxGpyZo1NgoB9UFQkPK9JNGyoKZQeVutkaeOsPYw6+r3PKlG2yFdl+vdC4LeyNLSqjLSEEaft+hesIjulO3KVZntkZJdlNDSNoJQXa/Dht0OLv7WdjSEVIyJ3caAhMP6N+dXm0Pd7C7OTo1rlhCDbsoD8IrSwBwBWmJgaVN1jOFR+hRS5TA008VJxpuhHebhDgKzBfmKsSZXHA9pvKoVBEQkT7vTfRdPU43qja9vF/kqKcLTkKqa5UWGIE/bHdjxqC6s7b4ySBFmby32C399Q4ulD3PcfdSIqXtixgdOYWz/mYxjYFoHJy3KiHEXh67B
 tIoSxVwY
 nVe3uh67y7VzlTB0nVjuza+KhOl09JterEeCjjvakB0Iai83ufc4WbW7NvqQVkwlqfnjJmW+p02lWBrIehGFKKs5r5CbR3FNxPGj34XzGnJ5jelddrEW+73AK2VYyraVbZT9CqHm2PolghBOR+aywY9ENNae61QL1B8jrGKUt2sV0xQCNGpvKuGJFSdXoiLB+ZfpTsZm5fR7RvyDn1TlTniVtJODbZWA3+tdESxkFWPGgt+eRsGItxOmO5j6qGKN4W083+PvWu6WiElI6kTq/nYmN7GzEuO5lRLmTdclznSaewjPnB+ORbZ/xCd9JUWSNfhvtWmgyChw7UT1ItiLxbvsWN+Em8ZzwL+i8BuZLgqzNK5VzMt4JAMkGrnHNARz3+NHR7sOcFFCqTIyfgLnSmYN5UiYDgUyE4/x5h3hJqKGf2fI26CkFnFeHeKFQhM9kS0qCD0DlxaMbLGYPpCXZhHAnedDz123vi2cuW1EKStz+4qm5J6jyfuF2iiKAaNA25C1o23b5dV5v+1U9R0Wynaw3FK0mZgAGOmGtouJXmLsCdTwCKTLZX35a8s+Ee2j6npgBhIzCrb3m98YcbZd7GPsnCDmEo2i+l/QXbQkcJLKcnYZud73j5LwTuTXXB5+ValqSqFLpGl+SzWmHDBHCzSsJNEO+ecBevX16HoadXsMofXbwhd9S7RhPlRaL7RzfYOo9RRgIhKvaLfh6u3u+llmVIABqaHM9JhnyxqrV0chxK6E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everybody,

Here are the notes from the last Linux Memory Hotness and Promotion call
that happened on Thursday, December 3.  Thanks to everybody who was 
involved!

These notes are intended to bring people up to speed who could not attend 
the call as well as keep the conversation going in between meetings.

----->o-----
Bharata was not able to attend this instance, our last update is that he 
continues to be focused on the asynchronous promotion mechanisms 
incorporating feedback from LPC.  We'll watch the upstream mailing list 
and future meetings for updates.

----->o-----
Davidlohr provided an update on integrating the CHMU driver with DAMON, 
noting that the CXL portion is complete.  A recent DAMON patch set from SJ 
enables external information collection and saves approximately 1500 lines 
of code, though it alters the request-response workflow from Davidlohr's 
original approach.  Davidlohr plans to publish an RFC in the coming weeks 
and hopes to present it for discussion at the next meeting in two weeks.

----->o-----
Gregory reported on the recent private nodes update[1], saying there was 
one missed commit addressed via B4 and noting ongoing work on Sashiko 
bugs.  Landing timelines remain stalled due to lots of MM maintainer 
burden upstream right now, he emphasized that active user engagement and 
upstream reviews from participants like Yiannis are essential to signal 
demand to maintainers.  Gregory explained the decision to revert a phased 
submission approach in favor of a single 60-commit series featuring 
hyperminimalized patches to provide complete context.  I agreed to follow 
up internally with Frank to encourage review, while Gregory Price noted 
that compressed RAM remains stable pending the private nodes merge and 
mentioned potential handoff of compressed RAM work within the next six 
months.  Nvidia's engagement was characterized as limited to providing 
feedback due to out-of-tree drivers.

I took the AI to fork off a discussion specifically on private nodes and 
CRAM with Gregory.

----->o-----
Joshua introduced an alternative userspace approach to achieve tiered 
memory fairness by implementing node-specific memcg reclaim, allowing 
userspace agents to monitor memory tier usage and apply pressure to 
specific nodes such as CXL or DRAM.  Wei and myself supported utilizing 
userspace solutions to avoid rigid kernel behavioral constraints.  Wei 
shared that an internal patch uses a debugfs interface for per-node 
reclaim, raising questions on whether such interfaces should be restricted 
to demotion.  Gregory highlighted upstream concerns regarding source node 
restrictions and predictable progress guarantees, while Joshua countered 
that user space can manage eviction and swapping order to control tier 
placement effectively.

----->o-----
I excused myself because I was in an office with the most convoluted 
building layout known on earth and needed to find the room I was going to 
be presenting in :)

Davidlohr and Gregory discussed the challenges of adding source node and 
swap parameters directly to the reclaim interface, warning against 
unpredictable behavior across complex multi-tier CXL and DRAM deployments.  
Wei and Gregory evaluated a generalized memory migrate interface 
supporting demotion, promotion, or normal migration flags rather than 
overloading the memory reclaim interface.  Bing committed to following up 
on the mailing list to propose a patch set exploring this generalized 
memory migration approach upstream.

----->o-----
Next meeting will be on Thursday, December 17 at 8:30am PST (UTC-8),
everybody is welcome: https://meet.google.com/jak-ytdx-hnm

Topics for the next meeting:

 - discuss current status of CHMU driver and its integration with DAMON
   or any other generic backend as needed
 - update on Bharata's asynchronous promotion mechanism separated out
   from the rest of pghot, targeting posting the revision before the next
   meeting
 - update on private node support as well as CRAM to be posted now that
   the 7.4 merge windows closed
 - discuss userspace approaches for handling memory tiering fairness
   proposed by Joshua
   + discuss adding source node and swap parameters to memory.reclaim
   + do we need a different tiering interface?
 - update on combined patch series for supporting non-temporal stores in
   migrate_pages() with memory error handling (series from Yiannis +
   Huan)
 - discuss Shivank's series for enlightening migrate_pages() for hardware
   assists and competition between the kernel and user use cases
 - update on Bharata's support for sources of page hotness and hardware
   support
 - Teja's update on SDXI page migration based on AMD patches and hardware
   issues being encountered that do not result in page migration
 - update on tier-aware memcg limits status and production testing based
   on the latest major overhaul

Please let me know if you'd like to propose additional topics for
discussion, thank you!

[1] 
https://lore.kernel.org/lkml/20261120-private_nodes_v6-v1-0-74f5f9a115c2@gourry.net/ 

