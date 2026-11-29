Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77786606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X26Att01
Received: by kanga.kvack.org (Postfix)
	id 902526B05B0; Sun, 29 Nov 2026 14:58:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B1D86B05B1; Sun, 29 Nov 2026 14:58:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77AE56B05B2; Sun, 29 Nov 2026 14:58:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 51A266B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:58:55 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D64DAA8605
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:58:54 +0000 (UTC)
X-FDA: 85489219788.06.30DFA67
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf21.hostedemail.com (Postfix) with ESMTP id EDAA41C0006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:58:52 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X26Att01;
	spf=pass (imf21.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795982333;
	b=ZqUizLVZdQHjYJAcmSmj6YglwzdMNIYIpEMGJATQJ38mc6Q4pVjXBTpBjsJkgNyXARTUHp
	CgpSOC+VkGoCxVxNSQ4lqRJrb4J/scVPsYP0OaX9fDM2CD7jS5eIV1KSB7FkaO75gbf/v0
	b/f6FZTMe26btWbiGZQlIVISHIizETQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795982333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
	b=TiZoR1Djk1toP+hJe/ucgyDTRLtmFk5RCdW53xsqakYf5alnTTOxKeLUZQ0HlLYQozHsbx
	feY4QYuxwvi8k8Kzyv7y1+n/CaiqFR86eMTvEZX5ERVAzC9pwMfE26NPq8/G/zIoXbCLlr
	9l+7oocHrvi9yNp7zUbxHjXH3c1J/pQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X26Att01;
	spf=pass (imf21.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49465892f7bso7164921f8f.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982330; x=1796587130; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=X26Att01/tAhh4pdGt5fCg+q96qMDk0EViBZE6q13RGPxq9mCDF3mMNjIHE2m188Jg
         QKtm0+hMNan2iute2wIF6zgfGYjIk7bJrxod3HCTlHudZzyTNguVEJSFyEKrdcWdQJr3
         lwLJxQSGHoQgkVOMTlc10sy8KFA7NwnnQiG17P2qQkODsqkoF/aqX3Aa8SODN7FMobn8
         9+t6s7Yx2PIlPcFqnxRkV0VWyfPLGXIzA+4Kcicgyp2OxWKKYurUtCbWOj8jFnOzXtCt
         wfzEbzAhxkYBC4OB/VT5CH/oIfLR/dFbh5/AsF91BiPTWfpW+t1Io6j0Y+hqqOVLVmwc
         ZMGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982330; x=1796587130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViH0S7/UpxnIdS9Bw1i7+pFRZ9JRIszEWkqCmJcMzs8=;
        b=NbIPQYcvUFJriSR7BSvRevAQqKjs67K1Q4uAGSZ+eho/OvGzCd/zFAnUEV4/9rJVc0
         y7qbCqDcz4R3apgG5uUY+yRi45MJn94/I/385AhQaXL9j14krvmf3L/q96p7FKjOkIaS
         qJq2Fil55JWg4oaiebgSk+KQi47mU421AAA1qpsPWItE8x3DXHtP+Hq9LgWp+hbBANKF
         HvrOgBItM4ZZ34uU1PrNE++XjQEcqWf6gMJSMEa2Lt2XsQmmDJAl0nKZ1uBvLBJc6FAo
         d394k6c1h0Dkn7AbiRjaX4WITiVevh5B3TmqTnNDSD00IRgQ1BXnhZTSjIJAGvjq2Rw8
         GDLQ==
X-Gm-Message-State: APuU4Z+MP4EAq9mTYS4MMGdG0cbYvBFcXfBrpbd4zS/qFKMf3x2TLlOz
	uJAJaQfMxrM5KHoCfg+/4WFa61jq32kQlGWjnyMpjn1BYyKhcD6NUni6
X-Gm-Gg: AZFdTZdJZRAN4LD6P8RRv6nzZOQdqxbX1ZtbLjqL04C5+asP4g5XH+hFP+LG1GVyjk/
	orkN97Iv6vN72BYEqo7aHMQiHdkoJ7R2cJIUTnXuV9Kc8UGPxveaRr2ddjQelmxviiI9CDAHNoc
	5ub4ClUc+FyP8DUiK1+sfaBUIU8z0avk/yjh0zDdgcACOEvnPuf6ExbKMssEKUdZws9vm6sClJi
	ryYn8m2Pfotw3RHaw9gHrt9pUW9Ke6PmaeAWs3CVGzgeTDIprFI+/L745mS6ndTkZ+rAZnWNC7L
	TqRq+QdHv7PwAtjdx2HRfe07YTHhn59rrWxbciNMMDSVQDiq5+MA1p/J1pRcGR0Nn+/qBwHXh38
	zkpzKHa/i8ATccajqWS9kNF0GIrIQhGrI206j4A2A5qL0ooB8IfAbytPwP57Njpej1NctZvmCo9
	cTIdpbu4KRozSLbv2pR/GQTC7cU0NH6IFP5m9AxXlnHo5zA9F1QbvTGcIUQamkbOZ5F/4nHvbjj
	lCLW3jAoHgco9S9aJXQMMRDAqieemNx4CePqHFY+Q8bsFEwja9958oWL95jaGCfY4oy20+XkKpv
	qbs8zIMfOzCNtgVdVPSBwfk7Bw==
X-Received: by 2002:a05:600c:4f84:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bb88809950mr632227615e9.17.1795982330255;
        Sun, 29 Nov 2026 11:58:50 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm744855165e9.2.2026.11.29.11.58.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:58:49 -0800 (PST)
Message-ID: <3e51b81c-7ad2-45f4-aaa8-2f3bc950f370@gmail.com>
Date: Sun, 29 Nov 2026 20:58:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: EDAA41C0006
X-Stat-Signature: bpb7a7tb13kc1yoxswbqwohoyzi9rgpw
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795982332-749827
X-HE-Meta: U2FsdGVkX197HLLEXKJZ42DxXx2hxncqTwv1HxmvbeBjNzXaByHLdXhY56wKX+t86YAHdZ3ZtKbs97Do/QvEIIPbI3Pk5tgB5B/P755M6Z9imLDHDBp7KCZLcoBb6TIiFlbxevYRUwXqofJrL3w14dbVMBu6qfQj359KNPPuTfSgxt7Q23f0JzbL9U1Z6UPz1UTZ83gN2//j/uiaHh5IGyuYAWqxrBVBMfECWsN/5TucemTWMBr1h485m+tpri2vVy31K/pESEEvUpfNwuE+40Q/Ad1Ln5pMANsUdwpN30jn6UOYZ0/aff85EjjQlmqV6VXx/ea8pJ1H7cz4PYdgAwdKIJ09TrYqlheD29nW98hiCYKSDou2XA39j3SaFEwci0waLPzCW0/Oi0ALisZYDddbgasRBk5k17DqLBz6P5Hvbw62DML3OkbI7nNoNofufnBttOzaElRt+xtdehIBofu+ahZRd346bRDngD5fiaHmXceD20JloAmpAZQKsR6bz9zOucRuMKZCFZhBqQuHLI3751D4OxwBcVKo1LkX80kycrQQp27w87PbPG4JhBszNNA+qNhxkauce1MzD1/GvXkIT+1kzNMBMayYY818BV9QTaVmSl6UJMY5TCm8AmmfnkIK841l5K+B/ENBEdqknoVsU6jv6hmwgQgUDr7CInzB3FigLsXjiyrSGzKzcMomXDoG4yH7a6UqIMl1n3nTFujl/LIeDX88dnpJzIZ3/u4pDDHEql55y0CK24cm7N3ZT9WdryrpBjplXPUr95m6ZrwZ232urFCBlYDLMcTDH+4ORmaetHVq7eCtsWrNVccp6mNNYnkwjiFrb7wI3qzcY6YmmhR9pXfIhwwiMbAtgppDhCIIAXxDbmtQdSCGon8KPC7sU40+Cj9UBVFzQGyFcQqUZ9ace6P4b42p96l8nRN0sx1TvZhj3GpG/Iio/0zEM/TnMR6K9h0JmX6ezpb
 RRtmwf7N
 EANZEADEdn6WQnzZi+LUAJSO5RkoRa9BshxGivX8mAEvgavm+b598VABrdq11nQr9aSiMGxDIUx0WoyZS83P4pdDPTV8jV1COT/UjF40OPOrquROA2hW6Tj/26wGCo28I8LuIduqjEhLnk2ubkYcOlkzT3r7pqQUzKifCFOHMDoFfQn9xW8QIn2pba2/B4Ta9oLzSw39UE2hM6ZyntTBPWgxMmLblxvsMS8TAkgj5+fOuX9mX2hqGzqChg9bgleu+UhsrDSj7/rKI7Kx0+QRs0t/dR5zOiFYdv1pDz+gPvgUwZJr+0djaVzpTK4W8xuuzo0RQKvnrW+4TTE5v9rYbva1sqDAjK/rUD3n4K8JufYMqFh3Wq4DUzwAiZ53z06uK9TA+1agGlVwES7sw4ouHC8G2xr9RGqu++yQQvLVRmeH2D0DTLUoEavHrjEEB7/kZn/9Rl23DdOvbETnhC4Adq3Sx3ainJPQSIX3sv+es2Iz7h9IojVolC9jKu4tbfXyVgS4Ujpj/PlXjC88oI1G/isLObgQ6Os6/a1b/iN/S5HOE1f+mkZRYzljmmIJGblmUC5Hd5H5QyFTPKwfmGMZlUNZ4NyfKs2k3nGixuiRxAi8AYCc/ZqpK6Gg8jDb1RBLG4U3vLMHZGNlZlhIhJ4J3o1qHCvwfzNXEIe4zmryGy9HZZ1h4wIx2hsJ9JRZqCAVu+1cAoS+BZWdfyqXQvpnoNyv3mIgMypeEJS7iNZpHGkwdPY4JCkdu00DHq6/QyRwVznVkPuosO0CE0wZDBiZH5UO8zxjqsWZdjQW3kFeghefT554ETOImZVYkVD6kEbY/PPo/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

