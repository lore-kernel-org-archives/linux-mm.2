Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62CB4606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NyfXnlM2
Received: by kanga.kvack.org (Postfix)
	id 34ED16B05B2; Wed, 16 Dec 2026 17:43:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 328C76B05B3; Wed, 16 Dec 2026 17:43:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 23D6E6B05B4; Wed, 16 Dec 2026 17:43:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EAAE56B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:43:06 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 93CF314012B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:43:03 +0000 (UTC)
X-FDA: 85551323046.08.6D65848
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf05.hostedemail.com (Postfix) with ESMTP id A847610000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:43:01 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NyfXnlM2;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797460981;
	b=babjWCCSCovlpHH+dcRIMkf3Ju/IjPUmqC2+uUgn8VUI+trtSlCNtITSU7fjg43fMF+j45
	66mRY3UUVb1+4jbNCDbpIEKdiMe1AiQW/ZKdfOFAhdX08/IsEF0CgPEs+7FjckZ6cLGKhA
	8ulIN8cwLPObBY3ajWtZaMbRY0/geMw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797460981;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EIv9s4Un+OjMUmNHkvCn6oAmS8zCQbTZoY9dOdIB+2M=;
	b=YMTogKfBUPKpIhNYAn4t5GyfLV2ym+7K2O1qKbDXpQxMkEW8K1xTLcNgO06f/l7e1itYm/
	f9lfHCWDLL74nQUGmlbeqbrc/63FT48oaPKKCyKhCWWEXMnTepBUwycF0LC/s+NBVGofrS
	xMO3yeDl/d4ydQMcFJoW6n6JdE6CLxU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NyfXnlM2;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.175 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c3441515fso21857385a.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797460981; x=1798065781; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EIv9s4Un+OjMUmNHkvCn6oAmS8zCQbTZoY9dOdIB+2M=;
        b=NyfXnlM2D2MQFItfqZP1RrvhZREA+opwZnmyiBGuAlsxVUVHHC13KhBu4byK45pT07
         7mXYv/Ns4wlNpixHfAPpT7FxmSI4hk66lY2lDRToUbHjKmpgpni5f7VrK5E0NrK/q4w9
         wbizC2oMJ3Cufs/qzgiFaORuSTkHFEBMYcZA5ZqYYYK1EiXEji/ABqzDpEQ3fNM5Quku
         SGhVZCAY3A6jzSIUzxviFGqHsON+ZgfPcHzxV5NZLpCaCl5tBPN4N+pDcf8nGLYG6sUR
         ub2W6LUMxgJVQ8BKAl3igyU3kHV4XTVwb5UOTi3oRyOThtc9iMvSmxwmCQPXPG8PQVth
         IKvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460981; x=1798065781;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EIv9s4Un+OjMUmNHkvCn6oAmS8zCQbTZoY9dOdIB+2M=;
        b=EWsCQ6Sb/YlvTnlQFHsdqn1ClWT9p9oOxHqkTkeaH7FI83TlIuxzqlX0d9NHX8kSVQ
         4Q45iVcYHDFwWUBTcqAfS20G4fqTYVcaVaNyaKBVvSCvkxKWSxL4Zrfqo+1jRLlzgcAg
         qKXGkjHiACGmYbpW64SRrb11bFF0c1l41Gh6mUpeQ+Um/C9gtjRwUMVZlAU32wGaH8qI
         0J7zP459Aoxe0C4K1V8n/f63HhgWGLDjEBA+R+1ieMUp1NW9xGIPVihol5pd9p4lXMld
         9hNYCENGaJ3azjwpgrpfT/2ukfJUr79NsNs18VmPOo2zZH+OMxn2ibYvLUgLPSudx2Fo
         xDlw==
X-Forwarded-Encrypted: i=1; AL+hErGxc5Siy8PyNeS6/TZDNZ7pJtumY7mb+zSHtTNoyChYp9XTYh0iN0xHB8Sat/W/D16AUvEMWkDPzw==@kvack.org
X-Gm-Message-State: AB4q+uGpph9TalSeJ0krRSSDceCQu+AuAyg+X8MP0lCgGaHYMOgHMUol
	vzfExyS+9dAKIqLdW0H5tiQqU9Dwz1AJRDKJwrV7KB8VPTAA9hANWAmSE3VIo2H8Pao=
X-Gm-Gg: AZFdTZeWU2l86hvGDhFOPvRV3Vus1ZOvbtQBwk5/fqUh2IyS/bDlXA470BQrf5glPyA
	RA/PhuXwlwJx0RI7B3WMFvIVrZ9CnyesVp3qndFj2u4kRSQqORUAf3c2ck7jQw7RBs2d4wR4bVp
	9/fwcBjGZ9F8aoZ4lvqYiHnyZctBxqL3b5LIk3eJfNleR0hpnOvvKwdP8XAoRgbX5qaPDn0EXOq
	gVU+aIZTjxYCBPO87EMJhRoPhs0/GHzt1Vs+4r9ocoMNIsW9Gz04xJC13l8XILkfb5rhkNAHsaC
	IsK8poAtlwzE2L5ZQCpCDTRvb6pjzzpiNw7fPhW21+OIcKaTlsh+Bbe4J06YWvND+iKFSNhe/qu
	rq9FkjnCTJZVShI8iWyaw0KD9MKXqbmtXUnoSA80adrRC/9UGyelKbKmDme+dwCEy7PsUoNSdr0
	nkIodgtXqRKKQWnxlD0qahR6JDy44yCpj9yE94XmElYoZ97iqTASb9aRWlSBXyf5gv6DcTq4i+h
	XuleGcdKOc0RqhPdP8AlAtxfmTsvZwEG0xbgAug/sGHAcYgUpAdNh4q/pCXuU9XZChVDIky1SU/
	S9uI4aYmtS3hXjhWDa7v97iS+EX4+oN1PohJQwnnECEDVwQL4OldHQtL9wIUSj5Csz3hYp2tKAE
	hDAEnhbraFAHPDV52b5QMVKQRgnfrVfRvNgm+TCHOYGxjnl9Q
X-Received: by 2002:a05:620a:3185:b0:94a:d0c2:ea56 with SMTP id af79cd13be357-94e6cb82364mr305160485a.9.1797460980917;
        Wed, 16 Dec 2026 14:43:00 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm29643576d6.14.2026.12.16.14.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:43:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/4] mm/madvise: don't hold zapped pages over a uffd
 wait
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
 linux-mm@kvack.org, linux-doc@vger.kernel.org
In-Reply-To: <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
 <20261216-some-more-ai-fixes-v2-3-547e9a8dd805@kernel.org>
Date: Wed, 16 Dec 2026 17:42:59 -0500
Message-Id: <179746097984.2840938.16235923625808051926.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: ntzk5g5gefz5fd5zascwumheufgdim3d
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A847610000A
X-Rspamd-Server: rspam01
X-HE-Tag: 1797460981-382485
X-HE-Meta: U2FsdGVkX1+adSnjOn1ETfwx9sUB/bE5WQgCXYwwaOTZMv1ppEHQwIjXN2Gcp4Bk3+hyrn5Y9ptLeZQ4syBypO1CdcgvXyIqNxAlvxNtHkPTJtBIMITNNxWx6eMEYgp5eBt1mn/h6lz4+tWxetrjHqFAnSVskKdrBSnBzG8vLC1US2A9zCD0ZW3kAK6wGg1viNA8/0yN7Mf0cWFxA8OFRyd3bhn+tXLmpElbS0pbhF6PKZnaxKcguzUGComg5xwlkYTv8GD1GoSx1g+HaTHiJ6F+7+O2qqZu56+XzwJFt+/IGUxWtEle3HxBD5muRebGVuZbsm08aBX2X2E6SzrNTOvqf0JdRFjhX7YJIQ0IY7QLT9439fDS7djivBGJQwYJH6cRa0JrSqjh9Mlevpu4YqtzWe5vSByMtoNL514yAs0k9lxYbkJgILnzl4rBwFWZicKdlE3SXLW1SY+2TTztH1KC1b+tIByD4/fncoEbrnytDd0BzU6bQPqpbo30nHfhQRbyZRYT31g5iujnCmaMvfCPIaKrbTbRtj+AUD46R+Y/p7KZA9Q5FlPnKArxzYMEwFDz12d2Z0dWLsMtdpqA2puHK1IeYD10X9JAZVW39EvNFoKB96LaUJNO8G63yO9FzccepMIPyRjgSVMInJ0OsMIzxAirmVhpgu53HJBlT9kXpDnMys7lceE7h0XNpgMnir/CnP4ZBfwquf7Y8OUUhKhFXHL1Ur+zj63S9d+dFoiBy1BIBv77d6CkR2qW5ZVkWjUuZo8aqADrsfF/qylU1/Gopicq2PK1c+Y1gPmLUqCuOl4dB32IF8vTkgV/UZ8IwVn65LQLSiiJNdXTG3FaTSeXpr/zMEV7EDz+hqw9sGpDDRGehtrehxOALhFm1SFoCddM+7evQywl5zyRHeMrG7awi2tlj0DEDEKHDG0mKdq1PaB+8/sR5hzizXp+JtOi8zVKKwMvXorjsl79E3Y
 sc5en+vG
 hPBXS6wJYKag0gVkHVJuo8qbC88yK0jw31Li0vJxCvXAWdaPTbM1jWnsG6f2NyxZ2yD9wQQ0unVwrBuvc0n+4N4lZW2ALDwPIZXm5VPTFJ95dRJdPpFgve3KWPGONiXaY4QLCV0oH6oVdFb2R7JYx02KtAT+UQWThlGWOISfaKgBOm2RfFAIcnbf3zadUvYyGGlVUCfLXNO4qmfzDYtwkqTuOyYKUeNXIHXAKe9DHKfvYSotHGOgnso0YgoGc4D/m9sVoKSzEO9JKl3inebPF1bxproABLhHrxjRnjL5ovvRkyFmHTn33FQWXB1Zhjvh4whOSFa3hT3yWvWWy2Lu/sEeXX+zJgZz7430AzRakBRnozZwZYv911LQ55LHDpqXyY4NVlhYm2PaG6KKXTiOnKzTfpfVYmVZbL3OzYcouootjDAUtYl3f6PDfIl6500Yfw4gu7+g4rGl3uTtAcaEvvnvTeanvWh2qS+DterzG7HGdNfxX5rek0uFwJFYqkiPxZ8lP+hLBei5OPkI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 17:52 +0000, Lorenzo Stoakes (ARM) wrote:
> madvise() opens one mmu_gather for the whole call, so pages zapped from
> earlier VMAs can still be batched in it when MADV_DONTNEED or MADV_FREE
> reaches a VMA whose userfaultfd has UFFD_FEATURE_EVENT_REMOVE set.
> 
> userfaultfd_remove() then drops the mmap lock and sleeps until the
> monitor reads the event, and until then those pages are not freed.
> 
> Flush the gather before calling userfaultfd_remove() on a uffd-armed VMA.
> 
> Fixes: 43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

