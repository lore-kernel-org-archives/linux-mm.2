Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E71EE606A681
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONACJ7fR
Received: by kanga.kvack.org (Postfix)
	id 0501F6B05B3; Fri,  4 Dec 2026 03:49:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1C506B05B4; Fri,  4 Dec 2026 03:49:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE4046B05B7; Fri,  4 Dec 2026 03:49:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B23166B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:49:47 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 298F61C3478
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:49:46 +0000 (UTC)
X-FDA: 85505677572.17.7F55FBB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 931111C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:49:44 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ONACJ7fR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796374184;
	b=isK/M9pw6lvfRNpVYIPCurFfmPzllvXCLLGwWQA8BMTnwi3lv9bw1Q247Rlv80oCtV5bn6
	vsnE13+OT2l68k+FLpKW7uZNuaSTgdysh2K2l4Re+3/l8B4MfodZ7GGm8KILrB2gLasYt5
	EHWcAkKh001aUC0uY8JtpOjZkF9wRjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796374184;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0OCG0K9RmJ4+FufADHfDTkdJPpz6OYsNflm6AHzzFG0=;
	b=GNlf7UucetTiCACIYVpjAcYpcIXVYr8bcdYTxV37laz2Tn9T2pp8YxU5os2HyMQ2wnR6s3
	wm0bHXbkP0Ay7V4fiq8GDhuKT934iwB1YIErp6zVB8f3BKknYJ04ycvj1hKrscNXLvSR+V
	ZS6MX5BWxNnK05LBG6E01XZjqk1h6Ow=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ONACJ7fR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0A1916273B;
	Fri,  4 Dec 2026 08:49:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 554561F000CE;
	Fri,  4 Dec 2026 08:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796374183;
	bh=0OCG0K9RmJ4+FufADHfDTkdJPpz6OYsNflm6AHzzFG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ONACJ7fRNCcVRt6RHt0dFF0/D8LvQDE6J1o4ifQOYEuipheWZfx49CwJ2QxX722Ea
	 tQ8tdntje1GNbxh/26S8jS1uN2T2gAw3bPNyD1t1uJx/qbcuBn85G2/4m0o8UzoF09
	 St8EgofzHUl7iYCwvwr/nJMFNIl5WvIfqtZjnkjrBS4OUpogtkTaHkrJx5O2bQ+9mc
	 l5t4m4hnPaPyDqv7J2e0ZE4gZPXMHimYEApyvb5B8pOl9Oy8BTVdfSeqIihKUm2QdS
	 NEVTj+6zxjdnR/AiN2DStn/ODSSzo3QjEBDUOvTRbaRKT5SMxrpE11/DozVlWavbvO
	 wZ8gojAd5vx3A==
Date: Fri, 4 Dec 2026 08:49:28 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin <linmiaohe@huawei.com>, 
	Naoya Horiguchi <nao.horiguchi@gmail.com>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Alexander Graf <graf@amazon.com>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <axJ5lJlSCwUwAWDi@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <blgm6hhcnvsaiim7e2jhbafeinftgbc5i4wi56cjfrkssfglhv@fiwze3d4p7rm>
 <2c8b1e97-8b22-458a-a84b-2e7e012bac03@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2c8b1e97-8b22-458a-a84b-2e7e012bac03@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: jcfchaurq9sb8sewmk67yaqfyo6ntfbk
X-Rspamd-Queue-Id: 931111C0003
X-HE-Tag: 1796374184-247323
X-HE-Meta: U2FsdGVkX19Ku9zXJ93YaeLFb+mGdI228hvyeKsaqdo8WDztszXOio4JMeC64knprv47sOkNpfz2BFzR9ArOq7FnYEHeqS7SxGs+5uMDFDsITuB6kFs7GlHGNFaqkm3naGJ12IWFzx/TvBkzhRszjGvUN1zTwECK23lxaN+ZSEgQ4KhvN5w2OuA8kLDUSNTSL+3hI7TZzh9zAsv4Yg9f+gedKbRAewJdWD77nhva51ZGW/dQEEepk8QPFCVeex9F8sA2rE4V9hxC5lJSw4lnFYRn/YAegbxzEDB7gPZrADWOpY1P+DiqpUNZGRRqNLvSC75JoX09PO8aUOmAwwXL/aXd6880UuGwZFzMyCB6byrZear1fh0CdgvicHuvat7T14VZTTQ+W4cAngpX2F39/cOFIzPreSqmJHInUH5c4FKczTBXMc6CLxXHbJKjZ6Awl5k8+NNYd61w6s+bI+lLxM/wqYbjgMktDhC0cl1c8FUccGFSBHOehSCz0M4n3djTxzsCtmJEvKXK8zaCg0m7qANGjoOBD4iq1qtgzzMLBOrvgY+Wy+gnzrlejaj8OCJRPcMsgMV6BRWJu1D246fXGbfCRXrcGpIbZ5zLqlaRlD/iTywZwBcynzt9jdI0lRK/dT84RgekPqBh0v8QxAUsLmWJkA90FqCQbQzlaQKm/uYepOu2ZMp1ss0lzv4GXUhSwoEfscFFrl6xCzjVGuaVx59YO46qgOAqXKvnM2Y25w3j3aQywOgSJ9eP6z8nqbx5X15Qg46maFGVKWdHcGT79y8+Q2ckB1oIorT4G+g8H2RkZurYzJHPn8WUQB470t6yKby/Gwuu4qScoLwOkA8j8HNHKbVA7vvl+s4wftWOpYIAdD7/v2WWPk19tS6mTWJJia0pHoq3Tca1c7/hecb4kTDV3Njczrr2WajiEOFMd1FO9EXDD2YxRHPKf+VVFcg3+g22P3z6Spcdv5l5Au9
 cStiz3Wu
 LvMo56dbZ0tmkukeguGkjF9jTKZ5W0kZSwdL1yr2H7PGFQWZn33eXa6M5SUv6q2I8V/FI85ijT/Eax//KjUaTzHPv0vkAlKpOpCc7xnYvQ7LJNgl8VaYy6heVCaygXktlx2oDfj1eU/KBh9BCJDsNewODHq4A2hQvHQyNQpbnlOmXdUV+YW91tixNYwuU6x5Ed84+8dzjSR5y7lF4SXEeujcf16ogiTlivb00m+dq7AgSDRHGsEtcneRT+nSGwRh1ARBt2dTVrTIi3XBQRd2KxVC/W2wwhwYxfVQbM+ki3QYxEsdknKJj8bjdW7wkx+hUYOq+PtVGUbpa3nRE2cAjoyt8h+X1W2Anm1nZeSvsU/N8PX3Yg2zT+2+o8nAd506hxYdQQgViX3X2RIKiyrOMtEqfGhkS1IIjcC6t6MQNIjTCzaUTKllLHDmJoDoen5rYNcWq8pmZOac0hcS7jlKugWF7vNPjh0rIyyYZJIImZuUXlRkssSNtpmbk+90yZ+f2fCB3pSnFqo4YjekiCIWea9VjL0RCHZMhXFHuzqY0RDQq1qU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks David,

I agree with everything you say here.

The intent was solely to serve the community by ensuring MAINTAINERS
correctly reflects those who have the bandwidth available to act as
reviewers and maintainers (with the latter being a far more significant
commitment than the former).

Liam - I apologise for any upset caused, absolutely the opposite of my
intent, I have enormous respect for your technical opinion and consider you
one of the smartest people I work with in the community.

And in general this change was intended to simply be a statistical
exercise, with no judgement on anybody removed.

--
Cheers, Lorenzo

