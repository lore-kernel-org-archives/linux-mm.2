Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 430B3606A327
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WGcmFQSA
Received: by kanga.kvack.org (Postfix)
	id 222DB6B05B2; Wed,  2 Dec 2026 00:36:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D3986B05DC; Wed,  2 Dec 2026 00:36:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09DB86B05E4; Wed,  2 Dec 2026 00:36:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D92D56B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:36:24 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 758D81C16ED
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:36:24 +0000 (UTC)
X-FDA: 85497932688.26.39A6B71
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf29.hostedemail.com (Postfix) with ESMTP id 66F81120006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:36:22 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=WGcmFQSA;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796189782;
	b=7x1KTi/e5NNHWjJry+G3hKN9oFWOhKWeCVFEXlu1vb/SZS/pRwLHlnHbZ31o0Loa6cnH6f
	BG2xIcGRZNVljzO4uYn0kLoYkobD7rEFEMl9GNyZL0fD6hAuPybfWl4yHqxeTAeOo+aE97
	QBTQ9QGH1lK1afW3IkkYzDPALMsYrOI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796189782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
	b=GfQAM3y053CPRPp2/QCcUNMXETPQm3D6iLlFFDjA/jQtfk9oPgqkUxZ2oFdSlmcnPF7QlE
	U+vO8EQnjHb/LjlXwi+hWXt8zvKIcOE3v0xp25Bw2z09zk+YLg3UHPKBrHS19RbJSK9f9C
	BdGq9o66DmyjDLK6SmdjGwG9R0ubfTo=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=WGcmFQSA;
	dmarc=none;
	spf=pass (imf29.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.180 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-53639b8903bso152704961cf.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 21:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796189781; x=1796794581; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=WGcmFQSAQqekHotDjrh+4kDzPS6I56WEBQyXh27JLObzWY+thuyU3PJvbDdkWIDi3Y
         ANDi2/padXrKu774UPlCACPIpK2ZwOCCq8hsdDZx83nHYqvzRJVy0nTUr7TEV2207+Zo
         Bl6aKtPSuwPCEx9MewWdi85GOTzXcFva+yrqMi9M2CayuVsWvyFPNqsGzyLxdw5pgC+a
         KFX11m0YaPP2bO8LVzDHvozrZD3E/tPqlRgXqGYjFaHolqBGrtpq0aZrPk/T52ourWYh
         z9Oc07je9X36a7U7R+0gUEWCyh7dZ9KDNwFDTVEMtjqtd0jM6UK9xTTlmlQabsNGO3Hk
         5XHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796189781; x=1796794581;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPqzRGauaqg6OUDSp3QUrid+PnKHr99xxwPoOcqxzO4=;
        b=sXxplnUNkE+619aOWNRhnehWitRbyR7qWmZJ6rKD7tAAorwC5t97dwQPFVrvjFjnq8
         KYMAmGtD65vb0Xx4MHsAzRKOJSdlJFQmi389dQRrQ2htJ/Vq7uvZJ5E10ssCZ2EnrK1s
         iPdLMSInSKhIi7ssF5xnevxrWHgjZEHPGDrc935JxMFyYM72NN85KMLJ4smTOsbiWHUR
         eeLbtd62nymiVFgmWrXUR1q1Dsm52doX7P9SmZS3eTjYNlLeFzyWlS7wtQdxg/fsvwXX
         DBurQ6tHX7x4JpJXI5MES4XI/8SieRqmrThjd1hniVQ5vS4DXiGH+BWzHxv0wPATEe2K
         JTMw==
X-Forwarded-Encrypted: i=1; AL+hErFgHDFKRgQFRr9PbZsSmYEcuhCuIr4GpsaafzHv4YnXqvOooK6u2qKLDH5vVlYbMDK2Bf7NYH1psA==@kvack.org
X-Gm-Message-State: APuU4Z90+h6d8RFHZ0QiH2R2j8Vj9HQcf5XTseQnxUqMwu08MvsYS98u
	H/204pqstSkIN8N3OeOgUjFSDK3K9977TIYgVH0lbv4vcdOoFk4qtFpIs1MdAvVjkyY=
X-Gm-Gg: AZFdTZc1AajN39xatnLokkqBPwto2DGMV2PdOlWl7OxYbbUAmIqEXWD4kMlUUdr/Yd+
	s2iV5WsGNE2VSXcvPRZQFUFMsfngW0bGp956IRXcY3ECeXY7/nXaXpvWztn0ZnzTf++wA89AIb7
	h5ycrdjhnTW2GrPFatB3NhAHWUIaJbahVrlxW4rf0DaA8e41roC6Sej7u1tTNg6m3AKnUX1bl4X
	SBiNURT7zaD1I9Wo8vt1VqIQk7yRoiKLdPTEveV3K/uJJ2zSMZ3YixlJfZgArfra6JhtK2oI52+
	z46R0TrO/Q3L+nL+iPV1ssQpsMVI/1YTbYQ2oZ4ORgARYnR4/TQzw/n3XIThJDamgqy22FqO/f+
	lWa5vQ5A2LPVgKf+D7l5ygRrky8lDJl5uOQDTLGLGMCLjLzys9QLUCiqD4CjPQFRulvjZjurjjV
	r7HpPxugQSv7LCmycLnkHbb98EbhG6u+xGP527l4ui8aHgCkhbIFtoW0ImnV3GvHY9OzxzDk2a7
	Y988fh2Y0/TvXlSaumDwyFVK16piUosB4Wpoit3N7itI8CfM65/I27rOGf5os2PAAGNSYMiwmiZ
	yX0eCdJJTgyYoZEhLCgtNW4DskbvI9sPBoi9uPDTC4mFA+aMCnjjjbuqAPjACwq7piZyItyJJAd
	+n1nShIg=
X-Received: by 2002:a05:622a:a38e:b0:55d:3576:dfe1 with SMTP id d75a77b69052e-55d6fce27f9mr601919781cf.19.1796189781434;
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921645f50f3sm241148926d6.24.2026.12.01.21.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:36:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the
 i_pages lock
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Date: Wed, 02 Dec 2026 00:36:18 -0500
Message-Id: <179618977885.1767256.10130010747849968545.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: 5m8dggb96yyzaanjsirby6jdd4cdcfqr
X-Rspamd-Queue-Id: 66F81120006
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796189782-626365
X-HE-Meta: U2FsdGVkX1+FS0Ah2zcnH/2u4WZ80iu1EZWsSuH3VqFlJK4R+JUOkyjjMy21JJAC4pEE59pAhD2WaljLgm9ajUxT8hTY/N0cpITKqIQcEIq+53Yd30c4qdZiw0jaDO6y1gxBnl4qsWyyaaOKpJv/Ya41nq+a8HEXjnrsiHKePyDU/kSjF4ykCu90e/3c8l25JwX5Htq26aUd5Tq/4711sF+U3tjYXmtlnRA38WBJcGBmAFbmALclO1pX+Q7+GNEpmCE2wbUNuLJD5ETf0DytfNXhpUjIqQ+5/fchfo8szzZgbsnXzvALEpPnPD4OKTCj9zLw+/i1CGeX0pJPIg7MrYaO0iTTzz5SA9HrmyluyqDVx8hMOo4H3gCFgBKAVbxNtOFOEF5cV0lOoSzL/1ye3nZTtQABZqZcP522m9BIv+D7f7Bk5Fe8YfGpUE/dx78MeSh09mQzRH1aXfUZZTOgUyWMWPZQ1EZJWma5SfkKEaot4rTkGS68LXkAkV0uGN7iWwUjIm3E7R4LjXZgF6lBXY5JB7rIOqeL7tAWxvlvgb77rAXbGYH+H0POMx5hfuWVLTNy6i9CiiQoxlqMKrjwGb8EglMtqeOrSxgE4gyVyB2AR8AjHiNZMs+ali5VyTinx5oYhWSoR+oxI1Xr9VgeIfdplcbo/RsSaxJ8rpaPHWxbdlx8irW3esvdOpDpHLQaPsCfvsEMqVXqah9wesjzLNeWEedRcBbVN54so3xfJVHc/cg55boiToXkwnhGtrr832NycP4Uc5rjXT+EAvIZDtYNfe125dVY3L59ubDBB1XdXAhxcYDYv2Ut6EFIzpGLYNyLY1/M0rKdC9tlGrkTLgQj6dFMgOwV4m2ySiqfQltYIJ/j+zP6ut747HRBVRy6URnmW3/NF0rmD9VW5MlSo/akDgVJfHJgWTzRn0UW2x+R5WEy5+IWvdm9AGFRfUXUpUEzuTWy7y5Cbqkk/ks
 4uf8NNhk
 okeJeMSmyKFwJMP8tKBAh5q/JVYAj52WJWqvCsgIAQb0Cr0OpY2MlTY14baMNpo2+FYQ942hhBKYAomW1WbfZ2wNJtyDfrNX5/ceFnuZEw9M4w47lYFXt7dOxzeAjLTkJFBXJLm/pKnvQwQLCc6ouFdUp5T/GA7fF1J6stSuzfzyEtf9/lGn+OA2Ga00F3nWIjtAKKIaSBrgN39SIq2e/CSiGQgJhPQp5AX3U14yvNSI9prgi6hTGWUtrAKbBYJ4QfMwj5HzNIC6HJA66IMkNSPrDLnLbtImdPnVBiPe3Yiz6UYGjIKM3bCfR96va+LBM0bahHIjbvVP3vGT6QmR4lNHurmzPnyF3KbunJzVxbxcfFFUMZgIXFx+tQ8dfeofNWOZJkvcw7we/tr0fbRnYS9xjlfkCjLyfgPEOGsl1I4i0PmThMScOYvZGUIUsF39JqQeZup0UaL1piMetwJw2gXToMaqQweJFbVzeDlxL4JCBXlij0OBKrMDaoe0fQrq3xNmvToLQkPrM33fayB7LlEhCZOq6clmDdJzU8CDvNlWoFj8hCpjCVlJxYkODaXmAF36BfBltjUsuPiPh2nFgkkQGZkiEYK7oHB5htkKzP1SPo3aPb9aiTeutSY0SGgnMlaCdE3N0kkeBMf8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Was able to reproduce/validate that adjacent entries in that off-by-one
overlap can now collapse without EBUSY.  Also validated that actual
overlaps can still return EBUSY.

Hammered on the exact conditions dealt with here so decent confidence
this change is correct.

Otherwise seems pretty reasonable to me.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


