Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38ED9606A33B
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHcEIzYJ
Received: by kanga.kvack.org (Postfix)
	id 4F9BD6B05B8; Mon, 14 Dec 2026 15:27:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D1AE6B05B9; Mon, 14 Dec 2026 15:27:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C0506B05BA; Mon, 14 Dec 2026 15:27:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1AF7E6B05B8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:27:51 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 99F6BA0B77
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:27:50 +0000 (UTC)
X-FDA: 85543724700.09.C65AC7A
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3CD70140011
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:27:48 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NHcEIzYJ;
	spf=pass (imf26.hostedemail.com: domain of peterx@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=peterx@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797280068;
	b=jHpD7dd203LvyeTt+MwN3zPxMaQs+7ohIfRkW3FA/LLAj/ckBB/vFku4CRixsHGlrZbP1X
	fAlY8z6vBAh7CmV1eeo6pT99mnTpvm2jCjnSPHc922KlkMkjoYtHqCldmIulz71ku5PANK
	+uQlHaZeuIfVi4Si9A//l3EjgxRhe08=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797280068;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vc4NwFSwCx78Xnesp/RurB26Z5Km0xW73UrhK8LERNQ=;
	b=OzQy+Cd2hVHkR6O7GK4S8p4PHwSC0BLcneaM1aOrKcd8QU7g48OcX31RpyS742+J9vAtJL
	GhN5r/KozU4pk6VL9e9yeNU6pAEE2toYPuHdA/1rvKnOJtCKyVSqlqYhh2bmIrsyVwHwFQ
	JhVdOCeuNCrfM7X7LIfcHS15XYu2Miw=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NHcEIzYJ;
	spf=pass (imf26.hostedemail.com: domain of peterx@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=peterx@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797280067;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vc4NwFSwCx78Xnesp/RurB26Z5Km0xW73UrhK8LERNQ=;
	b=NHcEIzYJvAYgKlomZ02O8skVAU48hUkotK6410aIUtckKIdBBGpTHBgTOUorwPlTcWRBkZ
	0ZMMW1UQqTyLsT5SLjTS48Ex0A2lyHVx481Jtrs/8T72/Iqlc7yAJQ7vNC3QYp2FE1KXgN
	x4RSIBq2sDrF441C103QJAZGpiNB3nA=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-vBCNzcD3O5a88zRPpL3BbQ-1; Mon, 14 Dec 2026 20:27:45 +0000
X-MC-Unique: vBCNzcD3O5a88zRPpL3BbQ-1
X-Mimecast-MFC-AGG-ID: vBCNzcD3O5a88zRPpL3BbQ_1797280064
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so4731884eec.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:27:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280064; x=1797884864;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vc4NwFSwCx78Xnesp/RurB26Z5Km0xW73UrhK8LERNQ=;
        b=sR5Sjn5EmSyIVJjuPdMbhaAF1PYTsFqrjKELIs8y+6XIOt7C0Fe4pgv4XT/31k+FAJ
         AFQfG6QdmDxF+SCOs79/jAFtyHD7cUfbHA7J2MJLskbKmEW3xwd2CZE5GWlOM4nDRbVc
         8+ykfqwAOjZNoCwwpOZuNX+0KUULBe/pSfkfy95J5r+AbvURKnPLkYXYOwHWCk9G1MBX
         b0kLA/xGRD9ddvvCyOAiplF2lEj3chPGjZKHWtzqmuuNGdPTI7tMjQJsEVV4TG1GMAIn
         pXjLACnZx5Tk+VGzHbUZxrP20w1CQyKvCdFkp+ibPmVVyVqvLEJ222NghLlHV71LChYW
         wQXQ==
X-Forwarded-Encrypted: i=1; AL+hErGg8QQe26zf+v1LjtimDJBIouruiRdiGJhXNWAPdMQ1P22xeomiwbfIF53xPrq7OG6jLB8fnXTe1w==@kvack.org
X-Gm-Message-State: AB4q+uEQBO2C+vWV8sti0mKzmU12m1z8Suso1o8ovq67NgleNZadRL0r
	3KU71iL67O+bEaReVPzzjfwzvlHaQIdKO1nMQpGaG36Us3sxDB6wmGMYxgA/8OXFOlK62P4OH8n
	Wj4dDEZXJLCWnUtvSovjvyelxGawbSdjUmx0pmCajAGe0xPzjgQVK
X-Gm-Gg: AZFdTZfprjgF0We6OfIFZjyhYYaIaSx1PTIUzaFmnYMzfhCHx5zM3Zfz5lEIf/tyNMH
	NXkev2UalIz7ePndr8nDWQ/M4hjyklzNY3P84LK6u5KNnvQQP8QWYrmQ6xbZQTvw6UKJgGGDqrw
	B7M9F9mbJ1/DdHmUIBbGaUFoE37HJDt4BvDD1Hd2bogZGkZEzVfrLjhwHA1HAbFmjELDNIW++Fd
	wf1P5ZTYYKF49h8f6L1vxS/cZOWSszp5ZE3hoT1Le8RiCJBUauGaJzcuLtTDj8jiXDJ4U2HacwU
	lZtJxHVcKI+CQT2s+FCEjlOLb+LFLYOqlAi43/7jIkTxXEyd7DAQguFmO3vQUZfrh5bQFEP88Kv
	bEnxhGZB63AW0julaB0BjDYEbi+4aXUKIRiwLHTTAeNzI
X-Received: by 2002:a05:7300:4346:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389fc98c7c6mr9091332eec.33.1797280058842;
        Mon, 14 Dec 2026 12:27:38 -0800 (PST)
X-Received: by 2002:a05:7300:4346:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-389fc98c7c6mr9091289eec.33.1797280058223;
        Mon, 14 Dec 2026 12:27:38 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abd14sm31250691eec.13.2026.12.14.12.27.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:27:37 -0800 (PST)
Date: Mon, 14 Dec 2026 15:27:36 -0500
From: Peter Xu <peterx@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	John Hubbard <jhubbard@nvidia.com>, Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 09/13] MAINTAINERS: remove inactive zswap reviewer
Message-ID: <ayBROI-tE3jTwiUk@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
 <ayAC7-5MFPK4wEyk@cmpxchg.org>
 <ayAS-KtHz67wcL-3@gremlin>
 <ba689d57-ead6-437b-a807-9fe896747bf0@kernel.org>
 <ayAgcJRaH1a0eI_T@cmpxchg.org>
 <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <25a5eda4-2793-4e50-9e9d-729790478af0@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: PbinUREnYZkOfEZWRDbyYrOmkwTXGqrh5vl2HXH453s_1797280064
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3CD70140011
X-Rspam-User:
X-Stat-Signature: y6ncs9dczy66ocbw45ujixeyjppusi1i
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797280068-566222
X-HE-Meta: U2FsdGVkX1/adY7fHCIgnWf8GuJdReDlR95jhsMh2CMAA/2p1fCWfaQArB3CCKri49t9gLtny716mSK12pCzIJgoDX8Fgz3ZJwWCrQT9bte8lA5lnGUwCNADLdu0RVLM/m23z1mktuMOTvQOeuA6RAPSlIYzkjk0B78NayGVPRPKYebd4/XWEie/EKXf9rdz6vLO3TdHiSNUmyqN7RQAjMzutZOYQNv3qlsr/dKzRjFAv2Bi98LrLJSqC7JEMxY+X1FypbsVQFQBnF0Ssb0trL3gwxCEdEnDHEH5ElosMG6IE5v77WE3RilLSNv10ImjbzK3oeeBZOVtzR4jxQTcrtiWx0JXdor5sMMLQOu30PlrvKD+JUnWM7RJvLgE0Syt9Up5Pf14LRFHVct4jONKjP24VKpd3v78/AoO+FienJTMJ+kRU4ZtRUyBTnY0aIuPK6ZZfeto+QtY5Z57fA1FF/seXiuSpE39Dlcn5SVyRZnXwZwqK5n70tdh25DxrOiUBeoRjifHl09GzO45VkZQO089VuLXgs0TM+Yevo4wz20Dd720x/OAwE60Pf59IBUGvkxyHrqPRtIVCcSxtjPxtjNv/zFahgILGv+ZB/ytWNrFZQXSIZXLIVcJ2Sy7QGyMv3iN3jdluklQQ/vps0PEETf5AXEv0/+FzGBDkntUwEgdt1LCTgRj7BB346PESJ7qyuyFuHrFGtmOJ4Gat6EkDGufxwhucyvD/Xih0hUFnbN3K0+ix33sjTiF1nhOsdJvS0JLmTfztBPygPfNJOP4kgWb1dmQtX5sMR1Jswa+pGQELOit3jFIjhcHEXhONF0FmlRMuycgcAjTIlFw7UO5gc2iOkHIgRjnBWOpaTEQgoQnKcIFQT7wOCU/oz4YHrp0yV4/mwXa4pF3wCif+in2Z9gcR6bJZXOAMytRShSheXC2b4eYkm+59ey0vPl5d26Z2WAYW57TSJZkGTDkKO4
 WDGO0B23
 Rza8V+RLjiCk13xJdq2UUx5LWGsV3+yKb4H96BXIGV5U/2Yl9NG+6iYMqmHxEOJ67ELNLZF4CRi+ewLhZjhY6SFDSb73OdUXwqI09i+gHM2IJcNopk2z6W83ddihUiS+gIRp39uEs2GHIhvVCwvpu2HL1B9hUix/BqB+41IKnLqm7nO9IdCp0cIw+PqPL0j53vnqTBrUtvUmKh8lxvkWnRhGXfkdII36sv9l3TmnomjLgjieOcVYaWxQ8RFr1tzKKzNKVg5OZK0PE4WVnScUJSw1eLjEibLjLYvmqVwNR9rNm8lkww7v0g1cvmr2oA01ClYqachBj/zwyjkkYTjsa+IS/qoGx7gmNeulT+PI+pK4ZApEmHShi6gdfb51I0En5Dy9Wfp/zjO0gM7FxQA9h66S6hyqJVC4Ph7aM6QUiPYREg0CRUiqvmzYqsHRLoQem7hRt1Vppxo1Er3lOnDhsv7eN0f3ejiLvoP6KPeMSowFGu/SLt4UrqhZYuNblO6Y/FoT21DNPPMc8xTncZY56zhTwAvWeGfiBP8k05+WqzbzXwKsu10+B/5udxoRdwR/lvCJfPOWbzhr4fY9eFNVmTs5QnUM9pN+tvoRJ/lVm1qy5tr4yEyOT7whDRsFKFJjnT/e4W0kxrnfdYys=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Mon, Dec 14, 2026 at 08:58:32PM +0100, David Hildenbrand (Arm) wrote:
> Let's see if they manage to even look at this email :)

Just to mention, not responding may or may not always mean people didn't
read emails at all.

IMHO, for this specific entry, if we have the sub-maintainer saying
explicitly some reviewer is helpful, I don't see a reason to remove it,
really.

If a sub-maintainer cannot decide a R: entry for one's own submodule, I
also don't know what a maintainer can do.

Thanks,

-- 
Peter Xu

