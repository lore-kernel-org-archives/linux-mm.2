Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63A44606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5PjldL1
Received: by kanga.kvack.org (Postfix)
	id 7E31D6B05D9; Tue,  1 Dec 2026 14:01:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7941B6B0603; Tue,  1 Dec 2026 14:01:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 683286B0608; Tue,  1 Dec 2026 14:01:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 490FE6B05D9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:01:27 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id DC3E0A0FD8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:26 +0000 (UTC)
X-FDA: 85496332572.13.032DBDD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 12EC220016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:01:24 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J5PjldL1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151685;
	b=CQjgHqwbJdvXXYjM+gb0Hj4++ox5iqVWv6QeJwoK6bQFXd1ZxxorjgwuIf5TmA9F5YS+Ah
	/LiSLowetpI5lo8gyftF8CNqcOSLW2EFoj4a8ZRK+7nu5NupYBn1MatLSOTPuIP9D8lxRs
	2JZm9lAP6Ynr0GM6h40CEYRs9LjRMlw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s1xHbeSPdadS5iBVUdK3H6uQf/Ad5LGbcmjsHH3g/G0=;
	b=nz8EIdZnGvVGU61kotCiSBaDvar7iFoKOHMF29FmXq4bS/EsG1UrcoGzaSgH6+JQgtxe9W
	fStuY8QDHHHYJQ6LmWCw47yq12vojatWIzk/5XGQADy+Zp+oF53YeNkrjNmrTATZPtGBWS
	wS+ReUtCG+nUxxOyi1CB7c+5hEkdfZg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=J5PjldL1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB38461FB6;
	Tue,  1 Dec 2026 19:01:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F751F00893;
	Tue,  1 Dec 2026 19:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151684;
	bh=s1xHbeSPdadS5iBVUdK3H6uQf/Ad5LGbcmjsHH3g/G0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J5PjldL1zt3JiML6XuqOVR/emwrGx856bHP/OYuySGj9g+/rfqoqaq3BpNYepq/bq
	 LMoHlmJlPsxW1RzAmeyxbL4E2kSl6rDveUPGyifvG2EyYH3YUARLD0iPR5RyM2IszT
	 OrUc8As29VKemchEBtF+D0ExPZ9TvJTVA3rYZyf8x7jZdTKFhSuPDrvP18v5v/NqIJ
	 qr2Kde0Ih6vrtjdCCAQS4PR57psjHFTfFw9+2ZzHP0MxBwYJhOSf1qe2r7tvIsW2j9
	 UdnbvpnFTO0K3DgmLtxqMCLa3EWlsZHf0DlfM36sUx8Pbb6Sh+9sn2K2HljwnDpNgm
	 3gjjxVn8IuzLQ==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:59:01 +0000
Subject: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
 David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Youngjun Park <youngjun.park@lge.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, 
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=878; i=ljs@kernel.org;
 h=from:subject:message-id; bh=54UqiIUTdde5EsxNtGhMYoSYxNZZCbmeTbnVv+jLVy8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf6uCQiUmbA1Saj0mYAUx/Id25WPtk0oTOL2FL/TU
 uI6WXhmRykLgxgXg6yYIsvzL+L7g0TC5nVe8HeDmcPKBDKEgYtTACbSJcfwP3MpX2aYSkInQ6p4
 qczf/4HOZT78G4+faclh7GXc2jzXheGf4lLfP9rBORudLz84u2+tyTXjhe9l/inqHbATUAhdcNe
 VGwA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Stat-Signature: rg8s6qijfyp59mu5s16xrcm6h3ch4sdp
X-Rspamd-Queue-Id: 12EC220016
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796151684-439732
X-HE-Meta: U2FsdGVkX1/IhGH6nCHZndF8LhE6javtATvw49aTLGNpIRGE0ynEq4wWI67e+rRgdWB+EDjmTVkpVk4/rgWZplPwhuVH5CG6QFmrVyQRbTrg5i6F5TNfO33c8PIwifeRXm2eU7rBZOmEGXg7CkagYTOqhENGQQp2dqZN0z8MEWo8B2FuElrW/Qakhu036Yk1mjXhwGPAvk3JTjmP0uyv3g+TCg0i1pZbYDPfGSiwCqbv+xVzW66HUSynuvpTkqVikqYYvw1Mcy7JQRmFnUXJPRHf6Wbp76APVpwElPDp2JFRw2uZOhc+yelLHhLVPjOfrUfJ4M0cxmyh41dcYF1Axbi2OqPJ0sRYtvnHK+wvftqQhgWpBrapxcAYFzuQZcma1jOHuGG6c9Z4DzJhkuNH9lDwXMzWV5wzJUBRvE0ceCChCBEwXCkmKe735qqQx6r3qPt9W2IpgXEI0zpDqaFuJ8BMh2nBUAIOMloMyuC0wenUgmvVPNFNsMi1nSPSRSVqpBb1ZUqi0TdPVUwD7GB0NNCfib53tzLSyH01/Y+jqviforlVg5grOVlYF3cSCyoJCG6a6kUwUhI0SSmDaTDbEK7ubdi5J3X5W65CQN8WtZC+I95nCnI2fDnY4HxCgm/MXuBi9qCZoZIFxl5TurAp/P7fQquhku8RbtmJI1nGyIS3we3HlOLH1b6cOPfa3MfbWDaGEYYL1XOmzSKtvgmucE33Bz09WYvUNeIdeS+vx4ayKWUYbezsgUWa3xqVQGtSd4rj6ZwgA7wlYzr9xbaRKkYPu/ePtvxLWreNI6aYdEUlHdsG9K0vvM3e3sESaMZc/v26mHfUKKWGz3AJY5Ui0Vn2FeS5MMjDNIeNCq9YqTdFLX5hiMRpYhnjOGj2qcx0FEj/Itnbq8ZcobtDFMpDtpZrg00vTS2nrnFUycqXTXCBVIzmW3byV8zsuDuIYcl0tQgTJ9B4lLY0eh8P8Dd
 5pSYy8vF
 35MOIvYF8axDCnlAozMSpd34z6cJmzvof8bzvFQngfUTppix2Wd0101fwCOvQQU9tIVxWFU+ExIJyi3bpTjamyo3piaYuwmzKj/MDiHbvEIcnYUO8/2YcbxJWzLsrd6g3/0kmEk8bkTciHlnE1w6gBkD01rYZhdaCfXQ3yQXfmTR/eH6JRxMy1e6XbgW5KVyu6q8CvxcPyyTPb9EreeUVbvgU1gyHWMeMdMPebdDLHtOj7dWTpwBQKG/Fmnfw4U2B56Rhnj+Qo0t0dllnOPKJnqc/MdH58fEYMG7cBuPYfV+hQV2sYWaRgU9BtEjiGXkFtiochhNiro4/nDdbg2+8EbbBYUjUQgFzbl2NazNBJiZ19EhjDJiKvm/rwTRoLhaX1eo3tRgf5nUl+RYbA01S0PmJsicbGBT4Qj45Zv2NahYT8bdBrONC3fjW0UidVaSufBvTiHrC48CVsYAUAB3Dn9wPx9qa5/228UUrmpPLFwS7bAb4C1HNEX5TvV37OfFAndRyDCIwYg+mVcj+CGfgP3VSMdnywQBkW7tXhd2fIzAMXXtvXlFlPy6WXFvdMXOUJ0G/WjoRKLvAdZ03EWEDnDE/+21EMMTqLK4ABixD7skFqZkxthiBJJol3Fz3Rf3TBOdsvEyEek3nhtuBF0puZ+64y+IUv5Nnxjim2qBR323VV+0lHkGgRNYBgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 333 series touched the slab entry, drawing 1,487
replies.

Roman Gushchin - 2 replies.
Christoph Lameter - 7 replies.
David Rientjes - 5 replies.

Remove all three as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index a4843d383a39..739c3c142c63 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
 M:	Vlastimil Babka <vbabka@kernel.org>
 M:	Harry Yoo <harry@kernel.org>
 R:	Hao Li <hao.li@linux.dev>
-R:	Christoph Lameter <cl@gentwo.org>
-R:	David Rientjes <rientjes@google.com>
-R:	Roman Gushchin <roman.gushchin@linux.dev>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next

-- 
2.56.1


