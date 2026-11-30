Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F0F5606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=KpK6AJyh
Received: by kanga.kvack.org (Postfix)
	id 23E416B05B0; Mon, 30 Nov 2026 13:12:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2165B6B05B1; Mon, 30 Nov 2026 13:12:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 12B726B05B8; Mon, 30 Nov 2026 13:12:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9779F6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:12:10 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2E951A0BC6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:12:10 +0000 (UTC)
X-FDA: 85492579620.13.A2C8F8E
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2AF8E1A000B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:12:07 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=KpK6AJyh;
	spf=pass (imf19.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796062328;
	b=OTGHN2wjHZrIj48hYvGou9H8Daz/45gvoSE78685Sm9vFeS+InQ1qG7XvJuzMSWc9BgeLf
	3+ldTiIEX5Ndc5/Tq8VRJRpHc9IgJ5RBLYz4F/FmnnprG0517tYvd71mdAWESLP16YzQE+
	o3HC9gRyZ+m+sesIVLDotjaGsjWt2EU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796062328;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
	b=wGwwMU25+x8+g92cM0u6mpjy+IVzodB9Xt9sttnt6wVtCy7rso9GvZYxoTlxs8QC1j5TPf
	1jndM80sjhnA2wzSMDXh47+zejS/ojj9/Yqa/Vb5Dbf6ZPzXxHbquinUV/Q+HAaNzBIQBA
	wesVxus4sD0xhP0WfbTQD8YCK9AWvAA=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=KpK6AJyh;
	spf=pass (imf19.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.174 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5ec690faf85so3804009e0c.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796062327; x=1796667127; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=KpK6AJyhXLwYxR2dxeudGuBLHBVQ5OfkUmBC2LJdF7ebUEbRMAQMG+TOcmJnjiFFj/
         9B6Qndh2/0qsLSY+bgtAgQCeQO39wbqXbPPuBao4dnSGrRB02QKlRiVapmcFz10nA6MK
         4tkL/f1sKxuI1n6oCID0RrAEILY1lupQkQ1ed9AvIKOvQ1qYEaH8BRZvx8oYnqthuWrr
         as4w2E9DnAyr/9GFMLpXd8Io/vmEKtLralkNJhmj6CnKTNAHnJpvJFM7pAPeIFH5XwoF
         hKJ+Cd5qyDvt6EAdIDSI3Epnly0JJ8yuyhZGgsm3k9P+tBjbJMuA8Rwrs1mKvEMar5eJ
         AfEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062327; x=1796667127;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDA9KFxYrkVUtNueBT0ZhF3RHSpVtb9q1qDnDNHyEh4=;
        b=kHyqQfMmPVzFRr5/SAylPqq+m7LNBYR740HYY2WYI2vf8OExqa59LbNcWRUIWD/v/3
         eMD93ehlCI/HBITOmToV1gT5PNMwhjC+e6r7mLoAgD65etTRXIeBOpoyA2/hYZD2vkAE
         WZ7n+oHa7f18mbC8Y3SyoKCyWFDYDG3VsWB4M7GhdtMcDnDoypq/GHNI21j8k43YHTAi
         XQURy0qdS9upkjuzh4WEse3hY20jEP9vifB+ntPuGK9qYSK94vpi7BlmLgsGnvVH+fyt
         znfgRde3pU1kg3pN17kxAoql7ER6r/ig9piTc9ksJjkd14EmmLHlS/8i7Jg0OCf/Vj2n
         rpfA==
X-Forwarded-Encrypted: i=1; AL+hErEtjgyUJWDJnPUiZmUBtcSRSlHkROJvdiKf+h0NFJ1JL8Y04haJ4EO1rhnmqjT1e5sq9ceMQklATA==@kvack.org
X-Gm-Message-State: APuU4Z+R57j/eOlUpAECVJ5ld/oT+JD8DlSf33iTj/sop0r1ZK0+a6B6
	6KTT9MO5akZImI7mmbKIjrxmCtSxVVQpQG0obxTL24JHgk1qopOpIjqZsKkvJhtzr7s=
X-Gm-Gg: AZFdTZen1llQnI81D+z92xp0YobXcn7h+JLl77MNqXPERylStgzEVXll3AB16d6fMW7
	Rti/OIiaw6Nm6wfSSFnLJ0pMuop1Fe8t/GMdMCODblzVqgwZQaeIVuDQyrFv4VvZ0Xfxkz7C0qf
	EobY++gEt9jU3fFf0jAmX/2RcPsnITP764ZSvCB3LMOovbCjloLqa4XwQ+YQ5F1Jf+qY6d/TZch
	PeJvoknK7uZOE3MLFqG/7bZvd3U5ZiEZfP2pusF3CAW57rSNdWIPkqm7oac6LG+h2FEFOPKOA2x
	5RlkN4ieZkKhHn3JHVhB1Xy0uNX0usB9zZP9ELoJtWYC1jIuYt/4gedKZ2JQ1PWjlzQYbhH02uA
	kC88LJAmm6pKVZvQdAycjQKbQrGkxS6fmRX7TTOP0VkRVM3KkxjhqF9c+0U9UwptAsj2V5JhVD2
	ZGJ7PbuEOLHZCq5YdsrJ6dAcN+kWxSS5TZ97n3XGOeGHfkZDKBYXgXfpg58LSF4ayfZLHt6il2n
	9etHW1TZ2Q7GaUcAq4bQhySAM6oxIY6Ps4fFB7AFkDkIP44+qSNuUYZKCzPsxO8wu6+SThntdCz
	kafNTx+pKA02khuqhuKQKb9Dju31krSZwNeqHhPL8a3WADOw224sbuow5yjlolrlhEyjmM05Dhw
	K2yTDmSU=
X-Received: by 2002:a05:6122:552:b0:5ce:d56f:efac with SMTP id 71dfb90a1353d-5ee8af6ef4bmr22545321e0c.21.1796062326379;
        Mon, 30 Nov 2026 10:12:06 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78880604sm289690801cf.24.2026.11.30.10.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Date: Mon, 30 Nov 2026 13:12:03 -0500
Message-Id: <179606232333.412063.9827468608746549903.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 2AF8E1A000B
X-Stat-Signature: o4k5d647rmuruz49y9i8fwr8r5ur5sfg
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796062327-611660
X-HE-Meta: U2FsdGVkX19/qfi0WrLuDVCxhuk+qOUfPlwk7PqI1gcJThYseJBURpVOYKYIp6tZ3R6ionD5GCS0N2sUSKjldG71/Fv4i/Zm1vZI1YtpF2lqUDPcpkFFcpi5yiUH0e6UcYnBjylgPufzuCpSCW1TOfb95PwCWpXe6Cpgi2WRORlGpXPeEvc91ttK1hkN9SgB9X4zJJndyXF3W3nHJpFIzAqmdT25IOR3r/wBPhE3fVG24DwJtcCeX1uijcDQsnLyG4TxoEqBN0pvhAF9DWMTZoY74BngNA8RXHq6NjujmHB4EFh+fQcXkxe7Io2tOT3gMgEfNhsmK4dxjX+68ev6KW4np+5zzsoy8CA/7WccBe1YdVTVvnjUmaWpOKBkx3jmbp+d8w5Pu6rGWHA8h80lBhlZbBVWYpIzE8RXSSSEs3u7NoZ/lddJuBNBSLBq14ouR6HyaUkpO1/P5N5S95jcQT+JMkghaj9o7DjmB+m/9FTOZwWizpJK7UrI3oFCRktPYr7sgUABpsh7CKLPeszK1Cr2bh7wIE3YgHcOMF2hB+3km08jw8yWd+jfGjNVRi4bWW629bmYGuXrUNkCVvbDZM+i2ot1oyWno61r8csUGtwQ5Gt7PHK9VFT8uGgk/ASUTLhAB6YM6hqHCCI0c7KD9c6T1XM3c1mlsRiq4r93rnnhau1SHT6IsCpquvx+icRapZ3cjdj/hs0Q3m4F6iPTLP2AkINYjZVLeZs62bALeemMGtrvIHsAR5AAJQ02GinDggoIxGvHJ/TYENXCC76IchupyjDRyQPFD2QWs3d0bxBAhA3PVaGtpLpE3yHqa4nZfPNCRRQRsxYoDWDkw2yTXxw4daRDB0XX3HAle9aaH/S0WbJEt0OTReQi5J0p/dKSAw8oPYk8RLsBV/JJjjJCYLD9eMlwXirJ+SguxrE6nJYgpICfgmjK5Xv2F5nEp/2yZ2u/pdyhoxO+fJ077M7
 aThDwfoR
 mIHtXXFCVl4RPts91A7ud/sb9JmzkK3ymB/cGcetuELXF+I07X9z1WuOPzGX5IswGK7e1xr9QWu9Ij2S4mTzEn6ImEkBcIkAvsqJKHHSkj+U3AWOtHb8nGbm1Ec2UyN7OVkwAaikpfkayg1CwvEk6OFO8Fj/Hzi6xgaSXGn4LXAgneEUK4KhYAr0vqUd/kgn61wNAGMfXXI7Fy+kqs0HnXFFgEdOPvQFAB7HUdns86xWfpFrhqquA6Q4mQH/epqwyrfZw+swDJvAGljUtNmFJz3W5tIUg9NpxkamK1ub5sDP1bHlqjFxtKToxVy/hnSE/4xJvo/eH88kKuO0Kgqgy0Bqt1CFXjpaCzd1kVmbG6+DksJ9xhOakP46UXKPBA2GpQCgrMP3+q7MdGzpEgV36AdbIGs3eSjfsOaMnTo069pRKhWvh/EXQoeHvC8T7tv7CwLhpJVf71SAzMbAFPrMGxkVhvxlVjrwilMCYyVCuAqjBiTWj4IZoXT2a7ChSrWx8LJhifBtsA/W2FzKhGFvQkvO14HPtotPSbKCkK2PUoIeLIguaLqRLameE6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.
>

Should we just blanket ignore mempolicy when spinning is not allowed?
If another mempolicy gets added later we have moles to whack.

I think then this just becomes a slub.c-only change where we ignore
mempolicy is spinning isn't allowed and always prefer local.

That also makes the behavior consistent - no-spin = no policy.

-- 
~Gregory


