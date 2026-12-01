Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22E8C606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmZRf7o6
Received: by kanga.kvack.org (Postfix)
	id 177B46B066E; Tue,  1 Dec 2026 14:00:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14F606B066F; Tue,  1 Dec 2026 14:00:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 08CBE6B067E; Tue,  1 Dec 2026 14:00:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D9C3B6B066E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:00:22 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5BDC2C1020
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:22 +0000 (UTC)
X-FDA: 85496329884.02.750A536
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 31EB1A002C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:00:17 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YmZRf7o6;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796151618;
	b=zuVA2kQeMb0gnsxPK+Qzjf4O8qKfj+qPG3xZrlqkAMZM0WOSTI86iZ8xbCpzf9O0tNt2qa
	oZwvg+Fw/gW/SH+jSBv4l9q0iLTWKurETjr97Iv0q7+jcVAh1foNMusyto5ocMrz1Wh6EI
	kjitiAXYetb6FgIbtABwLy3/lC994bQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796151618;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2p5JFHdICjpruFKCoSwWZEz32f8zw2cSKW7Bb+nl3/Q=;
	b=YYmhNLgC6e65noaAHBFBUmw/dmgzxIT2St1L2lHva9YCDKwmphoFeUnvD5KW4BZgiAJAnC
	3unydjxS9NJv8QiGgTi2E9rfDqs7a6ECHsV+GYp2B7GDoNvS8Sp2Gj3kCjouzujcqaK4lB
	1UNLizKDdIvRDCwXh02MjtU+ow1JWq4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YmZRf7o6;
	spf=pass (imf15.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 708D661D25;
	Tue,  1 Dec 2026 19:00:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9581F00893;
	Tue,  1 Dec 2026 19:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151616;
	bh=2p5JFHdICjpruFKCoSwWZEz32f8zw2cSKW7Bb+nl3/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YmZRf7o6QBDdZOJKF3My2APXMjpIM9PHAbtOysmmnvuND3IMFzhn8gq0p1l02d976
	 Rtwysat+3PwEG2c2qmhXdJnmH8WQtLaP9AYr7djRHWp9ka4jV+tNxiMhuAyeXAv00k
	 auBUs3AkGiN5NoE9AewhOlze9pVXCjvG+6GLm7r8ohMk1be+gNbvMm62vmpg1wIOG0
	 8+i1nmeXRzCP8vSmSwvyRqnbVMY/WDKEepskGfZFyoS9SDIV8+MSVu/OLpoe+9bL1g
	 zu6cTVSvR27aNCqQiqhpVT2ZYMBiokvpzzXZbn0FAXtaWgKzel/3DXMrdc/xDv35+n
	 6/pFDT3o3vKIw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 01 Dec 2026 18:58:56 +0000
Subject: [PATCH 04/17] MAINTAINERS: remove inactive GUP reviewers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cleanup-inactive-mm-maintainers-v1-4-a20c7610600e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=ljs@kernel.org;
 h=from:subject:message-id; bh=BjlAsKmuKbQUli6FIN2pS4oXD9kxUYBtequpofi/C7s=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLL5Jf5Y/ROd+q8iUmJ2rNbVzeml6+bvU/xstsnhw6zsc
 6JlZ59d6ShlYRDjYpAVU2R5/kV8f5BI2LzOC/5uMHNYmUCGMHBxCsBEHHUYGTZN0jld+kojsfFh
 ra91W3dioMDFIs5pP30tNpncbJPlmsfwvy5hesFx3f7b0qqfvvSonOrwkgirbzpzkmVp85w54v7
 3mQA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 31EB1A002C
X-Stat-Signature: qi9mobyjtwc1zzxu3xwo6w1px6a7gyp8
X-Rspam-User:
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796151617-222099
X-HE-Meta: U2FsdGVkX1+VUUvoEbD9rPLlDjXJU+V1FKsjwy9e1ac6zMtdaskb8NcpJbM3oGybz+Mo2ibJ2xiP8p5vgK4PhoRTV+N1FSQt9+1NS1emiwgaymRLVuZAgO9l8sNcv3Ei5heWtO7m99Og1vbj/AVjEWch1I7HAJtuz+p/7XtO9JZ+C00J4zmdHPCi25hN0uUBUZN58zOa87OCfoCwAkl1K+AYyeg2Lw+71bGW1kpdrm2ga/iDznCBM0YIIgeIVThxyadtjps3FakulsyGpJQoM+kT8zE/VrPzAfolgcDw1q6C/MvX3B7RsFEXd1I6JfugZtpb2K8MJngXrW9+frds9QbGbXqwdnL7Q9kf8fC3vurX02FnkA/9Ll7Lmehz2DcI6F61sEIFFonunKYHn8nk4FhrXmFLM0ddC+G+zb335GABHwwgDHfkWJa5SHiF7qKtdO2gGqTasWA6xLs3LGB+g/M2jakB1vjNowFfluSSObGFlzrrg0b69EM+vnvbsmSpF2stibbhmehsXthtfGir50wz058CO/rjO/9ZcarshEozIDhDr7XDf3zpBTLUsaEBF0tuaOktDXZhw2NZ9DCuDXFTjH9c7lWI+6OlpANxnp6J9EJNh5hMISzS/AbG5Ann2mxavJ9F2zN9mvp/uEtxGIOQ3yod4iAv+/iSfBg9RHTdUBF0B8EKbB7CfN4c+JBQX/x6SP7VGsgP1WsM0VrIzTuQ72bLPzd+x49i/7oF5i8DBe1rLF+n6kyqTUWf25UAfs+Sb+fmJ166dMmvMg3d1oXsq27lVI5JVPwQQJg7oEOfawVIM0N75hTCfb15FbvwIDoJizG7C+HXKJy+dAgugNUfHKFMDtamrKIG/LeMLVEYlKfJAGEkfjFA293Nl+DMBk47BmGdRK05tahRyXOYYj/nlkwLXSQlLyIko/IcQxZAPBEwPkgL3jRIVJ5Tg2pCZFc4IWaUgnZu4qt3HVu
 0535BKPG
 Y7K3ZiVzkQ+J0dmV1DHIu7AuqiwWodjIVp4B3hS7Fh52lWKiy7T+mkrp2VJmEmtj4WxxtzNrLcRpSesNKR56FohFw6VIWOzzhg5x64RdVz6mdgsEoZVImwRaOHejojns86BXRC4+chzlpClZGDcuPaSWfbfmv4mr0KYI71qR0EmIQ8+w+wZAOhn8Q0K2OcoLrrQZumpkWBXwL3HeRBO8vdD3cnQyArTe6y8S+dHKjUgbywXX5CYAyb4vAtqV7hbeWq3n7DjjA3T8kpp9k8tfef3TUIyPjKWa9IRemxeqlXogoYnsGhiu3RCZx0DqzVz9n3V5bM2SF3T9AFrqhi6P/4F/RXATgenhHEqkaIIbx0M5vYHW8067mAQqJBf2luqxr1UoxPNZJOmiIQtR5F+6vk6d+vU+q8NGhW9pVFRNIW6wbURQMRMdRyacKjxxExzN9FiujIFxGoaCThpTLBfVEVvcKfOUQ0hT+W1+iCBiOeqGmKc3ZQ2caHQRhse8zQcfTYOD+d/xvgION3rBCKacKqptERImsmzOw0yn5yfWydoTED+EQC278FnlFbRoX0e3P89OzvN42/ZcSdQ8g8B7Zh9DmK/oH2E18nHAGi1dvTr1qdhIZ39cYT6yTot5nt49uSuunmC+XcuhmVwE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Over the past 12 months 133 series touched the GUP entry, drawing 584
replies.

Peter Xu - no replies.
Jason Gunthorpe - 2 replies.

Remove both as reviewers.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 MAINTAINERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 11c114ce425a..e5163bfcc858 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17560,9 +17560,7 @@ F:	mm/execmem.c
 
 MEMORY MANAGEMENT - GUP (GET USER PAGES)
 M:	David Hildenbrand <david@kernel.org>
-R:	Jason Gunthorpe <jgg@nvidia.com>
 R:	John Hubbard <jhubbard@nvidia.com>
-R:	Peter Xu <peterx@redhat.com>
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next

-- 
2.56.1


