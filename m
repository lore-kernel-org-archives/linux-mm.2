Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30A49606A334
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aWDmusQT
Received: by kanga.kvack.org (Postfix)
	id 4DA4E6B00EF; Tue, 15 Dec 2026 06:03:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B1E56B05B1; Tue, 15 Dec 2026 06:03:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 378A26B05B4; Tue, 15 Dec 2026 06:03:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1BF016B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:03:11 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A10FA140ED6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:03:10 +0000 (UTC)
X-FDA: 85545930540.13.D978431
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf26.hostedemail.com (Postfix) with ESMTP id 9405B140010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:03:08 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aWDmusQT;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of glider@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797332588;
	b=fhZ81AO/Xxc3stNIxBHnQk+g7JbAQLExW01N3SR08Fr8qwymvzKOAn7NvKJ5qGXeS3ZggW
	FUwWQdE+Q7oae6CduVD14XVn94fbBf1aG4uPKkfF9LWWwyW5m8MuSbwvq6eJofnNKy20Ds
	IB3dAI8Qxk29W8xfkolxcVBzq/sY8eM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797332588;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PRp9XMHSrWqlWEZ+jfHUceT12w9xy4tcKOVecPZlcNk=;
	b=YfQZX4I356m2wk4YAF+maWdRU1InSClK935HY/Onul4dFQTkHne0U+AowplunT3LVNVU8G
	y75BNZKKefx97I4kvd1coNq068Z24wy5CYebW9yxpLYNS11nncfFz2TfehYALCWrCas+2F
	G/Ei3G7SkkHnFhtP6lzwt59kgejuf38=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=aWDmusQT;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf26.hostedemail.com: domain of glider@google.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1115432c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:03:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332587; cv=none;
        d=google.com; s=arc-20260327;
        b=phgEXUCFyF67W+er3r4YWz0SiNg6WZ4m+O3iTRDFZDKLZ3lDjG8FysN7rpI7VUxfIl
         Mkk7cMlU7M4PJKY/bu/OOMxRr3HiKupIaHUSKutWkN39vChVzs8VlWdwyE0VTmzWPimB
         QNmW97v+9uEzm54LJJ125qow4WLMoV1vu54IKRBgPL5njLgpd5+1FZbBT5f8Ztv8pHw+
         HPpMHTQNUhYZrMR47gNXLb0qMUXVAA139fUnRZmW+sBk31fZrX5UP3ooQC0M8D9eQ6Zi
         lK0EiycHCZEv6zCEdU5EELJbHTL52A/BMfHKaBWGo+ztGgNSXbAvozmkN+F8POhC+wWU
         eoSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PRp9XMHSrWqlWEZ+jfHUceT12w9xy4tcKOVecPZlcNk=;
        fh=fIZnlORzPAiWUPGYvRBlcDPrVaYzjtM6wzcZ6d+8PA0=;
        b=e2JW36sqCgC6XU0LCIqMW8bUpM7SshQvXfqA0u6QCtS3H2QvTyIsfiOAmaSrwBhP27
         7uu033REbq6biNoC7yT3OWX4CMkJ/VuU78VQVoRH4ebi5YP3CCpu6Ls7KYcTuuufSMbc
         UqmXMOhyLen4/n2jk4OONQjHjhSFajd1umn5kRnPQ0h30hE/BIsy8B3XZbNMwZPf0j7y
         bow2ym6kDU/mFRnU0SRsbIWgPZ5aD9jBYXmxbWVm1StRLVDUEmmhkp/bKCPEirORNoXT
         V/kglO2pujNuvOfXG3jXRTIv5U0W6g0tsIssn/WzLFsb6ZIkpScIWD97Jt/BbGyZ8wNm
         BjWQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797332587; x=1797937387; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PRp9XMHSrWqlWEZ+jfHUceT12w9xy4tcKOVecPZlcNk=;
        b=aWDmusQTIXSXea6+ZvSeU2QzIYV2fb5WNJZQ0Fji58fLMhUII2YvIK1kdpPSo0O1om
         W4RdL9Kf9gXP8sGAW05kmZFjNhqiTZ1bLNBNu7fjzJTcdu6kIyayYZMQHN0xDpXEsOLz
         hrXsLrb/ASmLkNfzoMoKmpYy7c6zMFPAOs/CWetvQ5EpXhjTw9tcEh6CNr72bqSt9wg+
         diEY19GKsO/uECm7xN/yED3Gmo6c1w2teSO7o809lwsphzex2hQ6v9QXJaKy65yAy2WY
         U9+qV4Z5v9v/2s2BhYeXUtPelS4/ePVF339Oy+35rOzWPKRH9auIaajdnKDw5r5dlEa0
         uLNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332587; x=1797937387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PRp9XMHSrWqlWEZ+jfHUceT12w9xy4tcKOVecPZlcNk=;
        b=PnWMJpDUbPxTxbFLaZUU3qQ2MXPCLYN97um7eA+zQlfFNM7gsTxLrG+iJu32ga6/PC
         B/dZmfOZQBTAyIhEhsUDHIawBm7yspK5hBIKj7d7+uJGSEUe5s2AY+AZwubOi/jtwX5+
         WA00KKxNkcjKJzNCIFde7pRBg/7EA6Wh/Nqyxiy9p3f8JEbY/Ap4Tk1t73CSuDbMJu/8
         Yb60pCLWwWHBlLQn5Sv4aDZWvRkwbWMw3Qwix9P81P2CEhqNSUIfo8jJ64jG0xdVZLfs
         NqtChoItQL5t4c8MqxMP9lX0KEL59AE/dN43bZKL7y232oOaWrXfv14Xy6ceXrpCU0cH
         SY4Q==
X-Forwarded-Encrypted: i=1; AL+hErE+9E2+V6ikHaZOW6oWlEiIv8//G/nu4HFHwc20zkYXdEeG4vw54oDHG+dcWkNU+oIDDiw+iPiz1Q==@kvack.org
X-Gm-Message-State: APuU4Z84+QnOR/7rxkG2vR+RgPZlYowA0s3bNWWQeBxWgqPEgljSYvUz
	LyNCWNPUZ2gcXezlkP2cgJ826LNNJrI5eHuMe9EHUZQ6JCXh+5k4QiKKMje0arjCkLQybQiDSSW
	1PY61qdV/NzDFnWYmiol0G0wRy5xAKT30/srRmpXc
X-Gm-Gg: AZFdTZevXPQsZWkFoCPZdE2vz5jjuYi3cBOj4yjRG5UFS4UpUhpoboheeXziwGCHbhG
	texHVLLcfRhZU0aXa/GQdkKAqp1/BU2aJzjE81w+3focAXnw8l++WYcCo7bLHLLKgplNUdjyoOO
	aokWf918RzZlLZk6PpyJm/vPQQYXc7r/3Opo7KiTKnpOiIi93WXU2OyEVUVEqCEn2Bk9z5poBfw
	GPhaxNf/n07bFXGK0vFY85h7keeMVyqPgJiZYo+njEXPN8LgNzWghNohASaBw6Kyk8TlGDfpeWr
	sgI4kUK0ST3ZlxU/YlV5eDlaw3ezzgfX5H4c9PQY8b+asH9bcAZNLs5ba+JYdFxtobii3naQkRL
	TdIxQNCuS86uj9OR7TbyOcZ+rtJzMi7MkqSPPwh1xHGYqe67zpUtgFlutvALhxkGPaPn2v05RU6
	e7YqRPn7M8ZxIE
X-Received: by 2002:a05:701b:4594:10b0:1b7:7f4e:7fbd with SMTP id
 a92af1059eb24-1b77f4e8162mr2645645c88.19.1797332586554; Tue, 15 Dec 2026
 03:03:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213104508.883929-1-songmuchun@bytedance.com>
In-Reply-To: <20261213104508.883929-1-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 15 Dec 2026 12:02:29 +0100
X-Gm-Features: Aa3M54qNdNq6_RJsijls0l21X0P32MpHhSGhgVQdVC9TCZb_Vc3VA_GS-BzbG6Q
Message-ID: <CAG_fn=UNWrSH74QFs0nnh9_hx-zQqrP_B4E0DDTHziXsingyrA@mail.gmail.com>
Subject: Re: [PATCH] mm/hugetlb_vmemmap: disable HVO with KMSAN
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, Lance Yang <lance.yang@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, linux-mm@kvack.org, 
	kasan-dev@googlegroups.com, muchun.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: yby51j7t4q1bdxn6d8urm9nh3cg947k4
X-Rspamd-Queue-Id: 9405B140010
X-HE-Tag: 1797332588-143872
X-HE-Meta: U2FsdGVkX1+PGkTReDkTgE4HWMKObaiY/3zvfnxrDRfdMCcq/9nqj5xSKL+O/47WaEdxr3UI+ytYepUWmuckh6i3NpONvKFINoLR0D1uW60G8FG9Y0G3/uvF5ScIBKICHE6R5DgGAa3pighQYDp/dXvBzejSuvDUR/QnDlDi7wyO6uwRmaVkwXhkcFr1Ep/crLI8UqNqNQVmvCC7tEFsJrDH+ptl4+INonJtUK5v5xIqpyGEI834Hs+j8IY26WxgopRCAn0rxDiPhn9D0T5fswWjLNRhlxhw9Yo6+Zhhc33ypMA8FeMhPSAA+ANkmF9fiWBZTbvNZvqPRZHZp4si5cu/yv80DNjqhZxDH7BE+vD29iZjrp5RTv1wDVYpFK4MsHrCwnyqmItk9771mrDDUKAemHUXwY0tVrZrdXVb/Jb75Em/35oMuhTR7qrKFj7Za93rylIlL1/kKFLVH0EWBqQISpF5NFr1oJiXgClsFZCuOZEy3DWpQCjwV5hliSJGU6qq5AzyRxZDSI/j2R4I3NK0njEVktHBcdMcLpAYuY/pk5s2ldMw6H96uEJ1Dp8m65K9I8GobKEJA1wybilRs3P62Q4Yi9OAwWU0jrX9U1no2m84wRm5Bsf9pSVDlNdTf2+JrWzULJ1mz5Yi2fN8Nn/HNuPS9Psdy9ElPdXk5/NrQ7jMUNK1eAXnv5xiaFHWLDuJRehPRtWBbu08/Td+KJryoeYNYmOZ556oCxJ5gyOd1dJae3vvkazqE7pdETDZcp26vyzuTBPsVE3KFqbiRII8pGwdod6g6mw4lLfd6C00XYQqf4V0AcVetyHZkyasNrBXkK9UxX1IJz6u/Uvn8purDwP/5qai6uGsYHw7CnaGG+wmSTa7EXX+bhNW3M/Di7NG9QxQnZv0CLKjYLbAlDiXPYT/IJGirPgO94uii0jOQ8vxIs/yxNtTswzjgtV0eDnhuzMwq4Zi0K/6Ke3
 a8q8JQOV
 qQLTEDvvasdXQYjfdZ0PQHIZey248stAjtSWvpOnK23qzRlxrjEacZmnuoRj9kaJ+jyzIpIftxBLDXp0/eS3f96Q7VhQG9vx+c8JHC0JWWg83XrHWEOaT+wVu8BMm/HcUqLX/NVlrO4u5etWW3rGiYuWbUxkrRWCP2bp+FqzcON4DLmdZPo3gIRHwlNyUhjdUX4DnMdoHRFRiq+QivRXiZTa+ChNgAnaSOhasEI6O9v7Fl2U+vWgq4UHf1McG1JFzWCvIHGK3Pp+m4AIugxPvpxwFUnfER2TKiCyZYMojVfoL62aegm7ItAhovPVCRVUD6Sw1kv5DfmluzuhJY9W5nGj3L7rjYEJPVkpo2ZzYfbGog9R7aRpeccyXHT5KFR9NN1Zamqs7Wh5i3jkfPBvk/u7NdNMMipgSJgjBDi7t90MKB63hpfE/dMMSCH84XguxXNno5dL0UTG23StYywWmd6QVJxAcZiFhAi0g3f4bMeohTcW64M5ErZAIdD4P1wX8mgRmK6Heh5Q7+LFMFXX1GLD+kmb16PpiRXZDV38Fl3lctm9Qs4ZkvLFnBQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:45=E2=80=AFAM Muchun Song <songmuchun@bytedance.=
com> wrote:
>
> KMSAN assumes that every allocation returned by alloc_pages() has
> contiguous shadow and origin metadata: kmsan_alloc_page() looks up the
> metadata of the first page only and then initializes PAGE_SIZE << order
> bytes from it.
>
> HVO frees vmemmap pages backing the tail struct pages of optimized
> HugeTLB folios back to the buddy allocator.  The metadata of vmemmap
> pages allocated from memblock comes from
> kmsan_init_alloc_meta_for_range() and is not contiguous with the
> metadata of neighboring free pages.  If such pages merge with adjacent
> free pages into a higher-order block, a later high-order allocation can
> overwrite memory beyond the shadow and origin of the allocated block.
>
> Keep HVO disabled when KMSAN is enabled.
>
> Fixes: 4fae1d21a54a ("kmsan: fix metadata loss during HugeTLB struct page=
 reinitialization")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks!

