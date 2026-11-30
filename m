Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DDC71606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZWiSphT
Received: by kanga.kvack.org (Postfix)
	id B04FE6B05B4; Mon, 30 Nov 2026 10:46:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8E3D6B05B6; Mon, 30 Nov 2026 10:46:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92EDE6B05B7; Mon, 30 Nov 2026 10:46:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6A89D6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:46:46 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EC999407BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:46:45 +0000 (UTC)
X-FDA: 85492213170.27.2CC110D
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	by imf13.hostedemail.com (Postfix) with ESMTP id 014D520004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:46:43 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qZWiSphT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796053604;
	b=hyNVR3o9U6PKMt0UbsyEL+tbSdrssovBf6Sr0UnUocwDMWtzCcBG2a8NFGPwR8UaXBrLD6
	AVUXKp1U5hkWRQkWHH1DzgsxHaC+ASl566H28YRUfZ0quQ5AmT2+AzHl2/hq3e2WVBxJ4+
	3ucSwBVTCTqJzRpUN7S9yWLWAK7jkbs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796053604;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
	b=U1DD9dC+rVpSBf6iP+GJTgaIkEi7IIsHWho8+DfDlm4R2a8E7Le7OkUqahir22QecxRm9F
	HTvE6e82C4wj9wDeBAJ8JKboy83SYxrVG8WaRUk8ausaloWiWMWhCpPClXwI4s3Ik5e8DV
	ghREZtJQ9t1skPH5LLHh/TjB4H66hAA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qZWiSphT;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.161.49 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-716c0217635so12645559eaf.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053603; x=1796658403; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
        b=qZWiSphTg08KDn1+7zmO3sBQrt0OIGM8HJ+5mg6UeYHAP/lrrSWZTXo0KmvffaOnW8
         +Xnk/dXWbnRLmjxgU+YJAroWRVouAFOhCK5Bs8ifzpXGtUFVWvGHGRLRWPw1wXVPtAR/
         thTsE9tlJzC2lQCnLv1DOlwRCvhIRIOTIPWxqWeajIpVArFGYKJ9GYgeXB0WufSExfrM
         XOTSJ/udnQH8hy+T0ILw/3d3efUGtcGgg5vsdXqq4wXsqN5IjZ0py8LnKVUfPmMXi0eX
         tDzUEyEfhmcEmM9bGCLoynEElwTnO3lgQaS0+xx13STll87+N9aAt1lLKlJU8tl5M7LQ
         3HyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053603; x=1796658403;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ob3Oibo0VXohLyuh/Gwt7SYScMXtP/VlvpJiqod7hpg=;
        b=uQUXGlBnDhAcqVYwrE2qPE57iWAKrSK8XsSkHpql7SkQXLixrzew18JXcM0FSy1VXg
         DOciIReq8e3j3KCl/MkyS11F7iWjQP6BuD2yrb4tuCN2rc8bfVfFXP7dpm6YKc2sxkk8
         r9GBfQ3bJ54nE3/htMNN19IHxlLEBy/CCVChnGmbDFN746E73MiWJUdmSdyOUlsnETCO
         in4pvkREgWAb0Zbu5ULczb1fS9POhG1vEBJXc2bJ/ElkT48ULi0hjO6XkFA/tth0NVx8
         JQl7+twCZ9+cc1eHHLNZjhX7c7Oa/QBO0guDRxw60eF7Ik3NxgfoU6UeofaRsP0ASD1r
         R9OA==
X-Forwarded-Encrypted: i=1; AL+hErFlkDfX0Atunby3bj7E1qM3S35lVFZ/6P51nMWceMQP3bvvEnRuSbC07wj/ZQVGo2gmv1DMsv/Qzg==@kvack.org
X-Gm-Message-State: APuU4Z90ItjjEA4zqsCU0oLDZWBWubifqtXsJVnGBmRCBvIcjGNvDimm
	AG4uJ+RZ0TeKWTuiqoyw9rL7rTQryelaKB0ASCn+D095WMWAOWbq+h8k
X-Gm-Gg: AZFdTZfBwTUM+NAH8xfJG0TI8HwieOWLVFJt1Ab7W8sHDMSLiH8TULB/iH9uGfxVlIS
	A2ZGy+DeCGl+/j1aiZZplYHY93VPDWYYIo56v6J6IVCWqp9iQtMxTIEGwJcgiV4dLd5ypS9njtm
	nOnoyb7ByvoHYuwWQakJWX4ZxsqGIKGmUIRTiAH4Cr9rCFwp2xnrCLw2xKRUHCI4JQEhpN+ONKK
	ew7jfjZ4cyjMCjC6Iog0GxyKcxh0sf4hMgR7MnLHx6uWjcCpkeiRX6hBIviVVDJcg0CNIKb9Ntv
	shymw1SelGmyZnWOcNvqRnfaCimBAKKoKtF+Z/pFP0iSk8byWwkFD3QaU6l7mPlG3AOXk+skSvq
	R9ERpjDQyl34gBbtXO6tzR2RMky+ZQh3RcA0FeXWhUhrvXxqvzQHQ9/URvYtDcRwXW3JFdU2NzO
	CUprb98hth9W4oEq7YG/ug7LUt5iCDErcRdcXe2X8Cc+an69rKqDhzfIhCxNMhl0ZtEp0oVbnQa
	boEE6Kt+dlzrNMb0JrWaXa1bMMWE56BB0g9BsF/Tl0ndpFdQsmelueR+6WLvCpA35JOqdAxXRfc
	wdRRQPyWd9qjxbwz5ETstcbT4CnXpb1qUAt2bFkg8vgZASQJuzqvMyQVx9LPrKzfk3i40xNPoKZ
	XO4/Y0g==
X-Received: by 2002:a05:6820:4dc2:b0:6f5:a844:b12 with SMTP id 006d021491bc7-71b327c8826mr24013192eaf.57.1796053602669;
        Mon, 30 Nov 2026 07:46:42 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:13::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60491337sm28183537fac.12.2026.11.30.07.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:46:42 -0800 (PST)
Date: Mon, 30 Nov 2026 07:46:41 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
	Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
	Yang Shi <shy828301@gmail.com>, Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH 24/32] mm/mempolicy: reject an empty set of allowed nodes
Message-ID: <aw2Z1UxMeHfx-BKb@devbig011.atn3.facebook.com>
Mail-Followup-To: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
	Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Hagen Paul Pfeifer <hagen@jauu.net>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
	Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-fixes_core_3-v1-24-f66094116801@kernel.org>
X-Stat-Signature: bc17eao7yckefszw8jt3feh6dpyoxq7q
X-Rspamd-Queue-Id: 014D520004
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796053603-81930
X-HE-Meta: U2FsdGVkX18SBZb7giCw2N4+ooz4v9YDJC0EF4QR5W6jswTFWLpOMfjfuBeIUfihy5CgCNBt3Lxeg2LjLwH3sLYKmz0u8KOMmVLt66Ncod4GPK+Alx8pi6xKLSqrWCKe5YqY2zQqKdqZ8w69nV1DUtEbAPG2u9vn9N7yU60wkWlUe+Gv+3zBVLOVcFi9vRlF3MKqofV/WkOKhV9xl++OU+NZlXB3HoF0lBPCF90x7tQpwWFAIRjSiTmk+Vtg5wgqFC0wsBNfzki6K8g+Ns/0yZv/XX1laoXgirqsGWOeqtc+FXz43/birOhVVJRYHprZB0LWWwFsgrwBzHakxwkgKGSoFU6eDZktK32G1KlY3wzMnY/yUENJJdSoCGKlwgrHhiz570LWZ+4B2tCPsYXgVU8lBfQsWC4UrIG2ER0/LnSO7M/YhBOchcsyz83lO1ZLGLTwZ5LBI5TQx23dgBmUIplyFHnul5GdfhMKcdsAIZtIYZnv76L7+3pvMA7RNQKfXWzuVzD0NayvmEnBsD1ZIcLOaHzYq7lmdtoGrpfAgPnu2yHPK7S/RUbwJJqKEAhc4/CxEHaeVRwNI2OuEK+QyBbqS3lMFGtnPqDuDosLQZ3ePuaYC318+Bop1LIOXkAymOFA2R5oT7oYp8SvqurTJBmr+dG5JDvVcMLOPA+vmzHWXLwGPWS133o/PY0aKoY6nipPuJSautwGKk80ni/c/iM36zW7BteUVnAR6LRiu6TfLctBMpd6oY0rWiVrQtSSEL9eyzLgzTyTrQLr0O64YLqktmVfXKFSEEj55aMAimpQkP1t6d6/P2i4JtEyO58LrGfw8SLEwJAWqMMUdSYIfNkvqaioGtopBB5sd2EVClT+osVhbPbs4c43zqN6/FIPficw+RLWHi1jxhGGn4v78B32JQ50FCanTfCWEUnQGQg4azQsXog+Y9zmk9MMzXsnRIF2ENDz6lXARu9xc9Y
 JX2msGV4
 +flV7ka7sO/wPRfMZ+0qUSFn5SKWwbSfiRHQzn+8O3ebLIgPo/TTz5+dC5izscjhOQFrEYLblTKc2Src+Lv7/LjZfjFqiwfO7e7dyrDmgDjjizElub7hsmZBFVEWjRhgSZFmyiyhawpOv+8iRhxARdYDcxQELamRY3P8XALVso58q/444hpiDJanyeE0dbLSWN7iz+FtlwuLytX7Xxj1vzjh5EQu4xGJNbS8ie6q9t6JmuwLxNXOe4kTJjOcMXaoYpMapUciHaOQYMuUvqlswVm5XINCKy0UnHyCPU59/4YsTbFQMqgi30BbeTdpL6n9ZMrDiNfAPNhOl3MLDzv8UvkjOu8p3rl119llY9cStPEbIf+PVvl8YL6WdwLQqJi16QOVF+Y5Q0bOhC6eAUppvPgE296OZdAib9rBbgoYLnOENG1xHotT2NdJiWPHnRudaZubuJYJX3Z8p7h8UPaeBOOalQGyiw9/SEmAfoAj4HKVkf9hqhjDwFlrkj5agJ4jDFE9LkzwGbR+uDECXmqQeuOsrGtuCtAeQIldBgacZAoCRLBAQhebThKhwoLvO2chNnew0jeO/dFO00jAe/rOU4gMLOzxL5QmnlTfYg9vUbx1F8G/wAFOwNcSD4FWjuDJwCkN650W3pT0TCLGBEcrCtRvTwYGRQRiPwGCchbFeSn/Pa8tp0bA/Ma+628mdSoM0Nj9rxUxPy0l8rIRu1VoleHXL5WgA3W+qhv5xDeEuGHimjXqWacQpYvUQyHwuLYXLooV2rYMiLMJ605E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:06:55AM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Installing a mempolicy with MPOL_F_RELATIVE_NODES can trigger a division
> by zero when racing with memory offlining. I managed to reproduce this
> in a small VM with excessive set_mempolicy() calls while offlining
> memory:
> 
>   Oops: divide error: 0000 [#1] SMP
>   RIP: 0010:bitmap_fold+0x43/0x60
>   Call Trace:
>    ? mpol_relative_nodemask+0x26/0x40
>    ? mpol_set_nodemask+0x43/0x90
>    ? do_set_mempolicy+0x5e/0xe0
>    ? __x64_sys_set_mempolicy+0x6c/0x80
> 
> mpol_set_nodemask() intersects current->mems_allowed with N_MEMORY, and
> mpol_relative_nodemask() folds the user's nodemask modulo the weight of
> the result.
> 
> If memory offlining just cleared the task's only allowed node in N_MEMORY,
> but cpuset did not update mems_allowed yet, the intersection is empty and
> nodes_fold() divides by zero.
> 
> do_mbind() and mpol_shared_policy_init() call mpol_set_nodemask() as
> well.
> 
> Let's fix it by failing with -EINVAL early if there is no allowed node
> with memory, just like ->create() would later fail for an empty nodemask.

Hi David, LGTM!

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> The same division by zero was originally reported by syzkaller for
> mpol_rebind_mm() [1]. The discussion of Yury's fix attempt [2] also
> identified this path in mpol_set_nodemask() [3], but only the rebind
> path got fixed, by commit b983c5642638 ("cgroup/cpuset: rebind mm mempolicy
> to effective_mems, not mems_allowed").
> 
> This has low urgency, as it is extremely unlikely to hit in practice.
> 
> Fixes: 8fe23e057172 ("mm: clear node in N_HIGH_MEMORY and stop kswapd when all memory is offlined")
> Cc: stable@vger.kernel.org
> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
> Closes: https://lore.kernel.org/all/fe33c767-ea11-43e2-8732-f752c9c1205c@kernel.org/ [3]
> Link: https://lore.kernel.org/all/CA+0ovCgxbZkXa+OU8w3s84R3KNPNxxRfmsNR-udh+afQBbGNmw@mail.gmail.com/ [1]
> Link: https://lore.kernel.org/all/20260528190337.878027-1-ynorov@nvidia.com/ [2]
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: update description and comment; add reproduction details ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/mempolicy.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 1f68a463b3bc7..746fd0a137515 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -491,9 +491,13 @@ static int mpol_set_nodemask(struct mempolicy *pol,
>  	if (!pol || pol->mode == MPOL_LOCAL)
>  		return 0;
>  
> -	/* Check N_MEMORY */
> -	nodes_and(nsc->mask1,
> -		  cpuset_current_mems_allowed, node_states[N_MEMORY]);
> +	/*
> +	 * If we just offlined the last memory on a node, it might be gone from
> +	 * N_MEMORY before cpuset updates mems_allowed. Just fail in that case.
> +	 */
> +	if (!nodes_and(nsc->mask1,
> +		       cpuset_current_mems_allowed, node_states[N_MEMORY]))
> +		return -EINVAL;
>  
>  	VM_BUG_ON(!nodes);
>  
> 
> -- 
> 2.56.1
> 

