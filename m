Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 788B9606A333
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsJXoCRE
Received: by kanga.kvack.org (Postfix)
	id 4F7416B05B1; Sun, 29 Nov 2026 15:08:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A79D6B05B2; Sun, 29 Nov 2026 15:08:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 396D06B05B3; Sun, 29 Nov 2026 15:08:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 09F136B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:08:07 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8C8F11A0523
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:08:07 +0000 (UTC)
X-FDA: 85489243014.19.8673538
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	by imf12.hostedemail.com (Postfix) with ESMTP id A658540008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:08:05 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EsJXoCRE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795982885;
	b=wKrIDfstYIXyMBCYgPHJILK1NfQ9cuz4v8DL6CFIhYFsiTdF1cptZg72qSX6vYXg+mcSRh
	ORpYPDF2FHR2QgYxGDd6rErVzCbR3pU16tvvnSX4nV0Q/drPHEU39DfMpC6c7dneveBV3i
	jGt1KYcL6LT/x/kIj7cIQJbSP+SNKm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795982885;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
	b=bBizA9Rzf5/rkz+jnGTDagl1kt+9kvifMAoSA0OmCGmQ7N2C+P0cbtEeMPdzc5TloFMLvd
	U38w/xgbBCqg2pJkVxRykjnBdoxOg1LeLtzpEW/uYbHBkOtj3vm1wS1jVWh8RRHT/JcohB
	2r+l4n/O8W4YmD6/J5qo6rC/FVxXcPE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EsJXoCRE;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so68672065e9.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982884; x=1796587684; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=EsJXoCREsVzo+EV3N3HTRUYiEFzEuJn6QXxiUwAUnr4wm10VRQl/d1l2ZebG/7gwNP
         lOztzdi9WTLMbkjEpsc9OM/ZOytfotawH7dYWtapuy8tvqpwQ+tkehrWGVL0DjaE+D3o
         Qz/TggMyZQKMhhUxW9n/B1ThbRH/3Io56ib7SMJTBWr1EyqAdZ65Q3N+YWkTuR78ThY5
         zw0UEQ488gM2qtcJLkCVVFGPNPVmsVIolTEzE1X0mKv3GhslTXqvRiSMJP8soRf2Ud/F
         AmEvVdsAXcJe508VdbNELSLT/m0MxBfiP2BTdp8OdQGPC8ykwYHQppLWa6i6UGCOXDqS
         OAAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982884; x=1796587684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=IJsBgARIxkJu6PIgDgjqllV55DwxmUCpNQELUCKR2+9XN5syh0hUEY5Usul4MP1Qu5
         4qP8NZdXAvIbdGB8ExyQhTm536YLvzMZW5nREcgxRaAa5OVgqqyAN0T3K/TY0N98c48O
         gHJjHOKJWH1FVTpZxUicfx3IchktZ2BB1yY+VgoVyUUGar6UAZGgbANsN2Y3u9FiP6xO
         voPjWfJar3b10+NSU0fXf8yh9i2j5Ze7DMUGh2AfuQ0denFfIr1x9rcgLnE7pF4BF6uN
         f/K+ltdC5KYPZcJkm6BIy0mJwqUzyVOT3U4K6VpdA3HkefsOLpeJXBb1y89x26i6KXVe
         aD3g==
X-Gm-Message-State: APuU4Z9EGGsf7jiQpGtP2sbl1cLG/v3rlWU/mY8h3loLYhKXFHjsnf2c
	XktHplT5wwQWOauPudhuLMPqJ9hkWfFh2j3Oo19W218OpsRGMOILn2Xm
X-Gm-Gg: AZFdTZdQGW7L5nLtYbZDFZmQQeLH1+mQSm95Z/wOy3UUu3D5EQBiZl1qSM3iQyqU9jm
	SbDt2pa50C7ui88ZQqNFcfxo1zGVZgDzM3uOVE3N8WSxYqhDtb3fQb/ZjNAUhrNCNEfk5YSBKFc
	2/kovXqweRugR2a9VqOt0A7ClOMRZTTOdIwS9UKnhLOrGuJluo6IB5HUZQ+BVD8bZEVWwBlvcuv
	GSiJmtFKEqmU03hAH0C5EWkNNB6he6MB7EHduRBSLiwR+8w5HVRacqfDMtlrH/NrsQ6wBgkO2G3
	ScEbj6PQzmDO8hspjICVRGji4rcWxMwFgXf2oQy+8tRvmdU9Qvs8p4Mk2VN8xOnTwk5HTg0cORt
	2J3S68wFZEDNoCWL5Ih1L2wX8CZowNgeDAqgwn2CbVJRnFa0lJ6cxZk87w/2d/jqm3RcZsR9lJA
	88zP8o+ZHHoxtYKEntPljCUCs0E0F+TeiayTabluV25wxX7XFcvMHnaYNI0CTx+WG+oXFV8uFFP
	99sR2WjQNIr6OpVExQkfCEIDvUxmxyS1soEo/+85e6DM5DvtI8rjq7EAUfIaZeDpWhBhdq3hk+L
	VvGz6pFvQl1paw5OZEPLLmST7aXi2uZL6JW2tyxzt0bWgw==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr653389555e9.35.1795982884129;
        Sun, 29 Nov 2026 12:08:04 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm835478825e9.15.2026.11.29.12.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:08:02 -0800 (PST)
Message-ID: <a68e5d5a-fd96-458b-8d0e-97380dce0f46@gmail.com>
Date: Sun, 29 Nov 2026 21:07:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the i_pages
 lock
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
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
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: A658540008
X-Stat-Signature: x8ia3eybk73zsj6hz11k83hio46e9rfi
X-Rspam-User:
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795982885-895877
X-HE-Meta: U2FsdGVkX19AWfQE3qbuQDeEvuspuqAHHmnWMwB5VEPdPq8QJ+K2g9cBLZLaCzEH2Ed24izyHn52+JVvIy/mc1FBI6IUxHGEvjNHRT8d3Nwu5w8A/pUH/yoVh7HMAqFpf7OZbotijuNmtxSIyhzG2ZFChX6hHKBdDDQIxhYl4zAfqzfYn9N3tDupUJIdnfjYP5ynlTu2XB3T1Rye3yDLHD47bEVAOIYyHsYVDYTMenVaCtGeBn/Z4dsy2/nIJAV2VQ893SDg+Cguo4tY2/EB7YwlvtaSakezGBaP+PIYDZaAe3cR52rhnID3PlvvXcppbVQn/n3Za//NtlbZNc+lDKWaXbnnf2iraImv+0No224qHOEFw+lqzH9EdI4imaRai67Orrr7s8reGvsBWt+3jmLBSZOf/Gh7S7cGEm+d8u04kht312BHx5XMM/8spnhf5/52mwzjrHxjn45vXimB9jhuaZGvHclNcfE6wCLsfYGSQeekS3H9mOprdGFzEo7RP7brautDIyWBuJXKTtVAzUAZ/V0JnlQoDiroyx9S7lUROBoP4Ed4HhAQYQBXcUhcJpuoQAaJAmAeKurKjgo/n0Bht3LMsd3rRTR64p37Mbeq1NKUXgBpnuAQMhNYwg5fbgy0Fp0lodGfgfFAq2cHP4VQbsdKYhda2aMZRlLVFst52wvY3d5+MBsIgflFvPxeLyzQiKorymFWXkWzPkU47g267z+GKKhgEx30lOz7jlO8TR8ay1F5TzQTvdBSpjoC9qlLpS/OiSLC9z62rQjMZC4PUNoWjN9L1lWRfQ0K4TPYhHflv3/cPoxY/MOsOpNldytBsfFmAmD0u9HqjdFTmnco9B8pA6UOnH25pLqR6w7ZfjkwtdN8C13qZaGK+waNbZZae+rnFlZ1OyAdvp5MA8YASjoRNLKgNqeUOCcLxhLkNxxIoa3hAyWlZH7ixYjyHO3CdMsImGMXSEjzZcS
 gpBxPIez
 4JHl1W7gUsqtBzEIUgLG1G6xxlINiZz4ifovhaNMJ951fMBTqhGJnYRlePHJC/ctKlgtVIOoeXKiYd8W8ecmM+RC1c14y5ERCDlAxyMSgseV+HxnwQmaEfgRNaYjKE3wEDZuBegxlxG9lDNa4CbnZ+GlO3gpXjq7my+UuJAO7vc5l0n3j3dcA2nMIj8bzW2RrA8VHcCGmyJTbsW2pL+9WEB9Xbpfnl1G2RvEqdNSL9EzqbCQ41aQHFCEu9KI8r/QQHL0a01yhxCgDy5CFTjDroZMMhBRnQTxYYwOpnaGHSboit+BFatwrbNF3GrAaFe8eXZH+jeDzeCLFmVMpw8H8V46HbeQGqJfO4o0TPMKD0/Ky5/ex4l3HFr2D4bZ5cQDeTzOzsovluhpfwp2u/ySCaxnvk48EGYhUMzrDg6x4WF+xKl9OGMZN9fWK3iovti30O4gvEtP9iy8eG+K0Hb4SScVAn3M1hYry/o+FZDK1PVc4lQhBOo3zU4QpxQgKq+KqcRuzY5pnc0LGIhw+tYeOs0fB1/ySedyNjxiHDuqQBY2zJyOpgcTIHSm+4a89UUMiQY5x6i6PKnpxbLUWf5R4OLHkHd70BO0gqRNCKd2Hlhgdf+M58csA9Wh3ncDuurCVVWm4VLM8y2vTZJgLFvllOReiVP+9QrEAsosMYx5rzVsfesarhMbs2jrpWZZb2sHqGbPcyDbwxu8nt2/rtBTc+yU/rfAf6KRp7HvELCQNIxXAcz5b0VktjRkw8Qd2UfBZP/9qOqt6gJYWPPw0OMCOBkl6lz6lcvE5mR0wyhHuJiK/zixR8WvkCob8JbAeuCoe/oO3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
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

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

