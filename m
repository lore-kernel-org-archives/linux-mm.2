Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E90D606A331
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=rBiN71aK
Received: by kanga.kvack.org (Postfix)
	id 404396B05B1; Mon, 14 Dec 2026 09:53:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B4E16B05B4; Mon, 14 Dec 2026 09:53:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27CDB6B05B5; Mon, 14 Dec 2026 09:53:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id ED7F66B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:53:44 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D99D6A0414
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:53:43 +0000 (UTC)
X-FDA: 85542882726.05.A9E28E9
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	by imf26.hostedemail.com (Postfix) with ESMTP id A718B140010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:53:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=rBiN71aK;
	spf=pass (imf26.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.224.48 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797260022;
	b=2rNae765Vby1cdHsat/CVW4f65JI2hfp+A/JAKJcLpbTf1QlSQhXR1wZq5ctl+ZOtz3UAJ
	Npdc4OaRfsCtCEPPhPoJD7C3uzKfRyXGVwnG6Jww9T3k5Y4JOsIZyMK0mB9CfXvbBqSxZ2
	k6rgtgXq8OTr33RS3S/cmFkZCpBya1c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797260022;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IFHMrx8NmR4T9oq+HMZMvBFrYKkJ+9udf2wdd1ytY08=;
	b=4/CfiEQy4Hd8ydMRzRUk/V8kgL0VNvhagzgw1Bho2G+t2iyA9sebdaPyH0a2+T223jVPBt
	oIjEr/lCwizz/xTmYkPMU4bjAy/jGO8GUC9dSybCPJgPujKR2Fq9Wn0NlNRsEP68WjgrQ9
	5b6mAtiXmA65NTKTmBGNqwRkCPJYCTU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=rBiN71aK;
	spf=pass (imf26.hostedemail.com: domain of hannes@cmpxchg.org designates 74.125.224.48 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so3799263d50.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1797260020; x=1797864820; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IFHMrx8NmR4T9oq+HMZMvBFrYKkJ+9udf2wdd1ytY08=;
        b=rBiN71aK4V++nT1ClVdnixE7lVR9em2JPNngd1emMsUW4pcE0aHsgM0NcJz5pBEMdu
         aqVLr2LQO5t3s0ATaQAvySI91vQB5s+eECCGZyzaUFMQVg8Gd+P7b44t6g2yNoKeOG/Z
         fckEaG8cz8JRWBZ0Qc8/YGJ2Z+UHJxyewtCoMFrt1xxpGuA6KqhywXtxglNF3r4o2J+T
         w6VGx5FPRShCV84WQPHzKzUtUHdYHli68wT1ZzxuPvp3sM2vJOnjztlM5JPEikzKJ95K
         mx0Ljoz1ibNVfH+2aW6UAeWG1aMeTjIXzDLWjkuFoQIZGG4cKEpcsoeh5fnasKIod4zw
         gsyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260020; x=1797864820;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFHMrx8NmR4T9oq+HMZMvBFrYKkJ+9udf2wdd1ytY08=;
        b=ra4PO62qJtcp0y2c5nLe+Y+eBY8Qr+/imC2im2gP0uBJXDCDF7XMoeKHkOhklNzZsX
         6q3SLvG2EvW3fXZPFFajKWAKoLnKsG9RuCOFfI1Y/hOjlQ3N0rg3Kum9PsRL2oO8ExUC
         kcjeW3iYy4KKz9hcOWb94YP7H1rSz4MkK6iXml6S5DQktdX7UaxpoaaEX3go+fqLYJDY
         m6hPGXmyPHQK+OI0g3tBAiq/zP+j7Mooz4n/9zrcGVonqKw5/r7A/vjsGevj3rthHrL7
         v8aeKq0cm4lQiw82LkznYKzm98qRrP47cQGkhXMu5lGPtc5QMaVtwUfeohnzrNir4Xs4
         Mn/w==
X-Forwarded-Encrypted: i=1; AL+hErHNrKoVw4cRDfw3JQy9YNyg6+4DxRlg02SXB2WhddXMnddBKIsjOjfdBOftLKNIn0FZb0g9cKr10A==@kvack.org
X-Gm-Message-State: AB4q+uFTOqcG26gmWacpuVyYPcshOO3aH6aunKk8dq1Tu5gHxZB4a+2V
	tCq68VEfVXgaoze55g+kHUs72ZoqqAWHRSpUAljfQHnzFXiHK4c4BhRk+aWwvlPb/fk=
X-Gm-Gg: AZFdTZc5ByBaw16g65ZemVOlteyBDZg7hvZSp2NYSYw09z7FsPI2XKnOFjKBeUgq7jH
	tM0wCO7bm5orLM8aAGNDup74iobcLnDGj/EEM1aRppfu2VJSFWW8CGjqznjU5FlDrNJhcZw+Iao
	oQoRHnxEiExqHQoD2Pq91eRZ6krR41rU90WY6RKJiahU3QAPgFtgxb3xrU/GmCBBxoEauGjxeYs
	IZPkkucHbGzZFDFcRN1FFUiKQ89rrkyv2zZy+Ul4CjdEisUwGi2vRdvfBOy5tptqdV9f/GKrBHC
	Tchvqz4rzMeSmUI+Y9DkV2RcpQBM9w5faAMyrk2zE6RJTnYDyIRhZZUAHJc+3mNGtWJPh2dpZYj
	4YFkn7aLbRi6E5BnVKJCAH5ZRc3Cr1mLH98Es50KSaXHcTBgIaudyOP1roIh7TkY9+8S3JUPVxB
	jRzOF4Vei5FIh5cOIpTFuqRDpl5ZEDrm0uT9m60Shc4CPayqVqhHn36aiTz2BmCHwhDD49z59bL
	AhaSizMr7vAV6Z5OzJsZFWODHT0RFA3In3VpGQWmYTK0z9Cwsv91T1dzl/duZndWcrHkSnkCyDM
	hx686qsaEGGvlF+lxhFBDdm3XhJiB9iFjICjcbzW2uAjUtQ8
X-Received: by 2002:a05:690e:144b:b0:680:4714:d808 with SMTP id 956f58d0204a3-68067e24e13mr2570715d50.38.1797260020506;
        Mon, 14 Dec 2026 06:53:40 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069678847sm3163049d50.17.2026.12.14.06.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:39 -0800 (PST)
Date: Mon, 14 Dec 2026 09:53:35 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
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
Message-ID: <ayAC7-5MFPK4wEyk@cmpxchg.org>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-cleanup-inactive-mm-maintainers-v2-9-01225afefe67@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A718B140010
X-Rspam-User:
X-Stat-Signature: xwijsbjbyjfmo7d5e93ac6nfm5githyk
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797260021-778156
X-HE-Meta: U2FsdGVkX1/9CX+LV/A4NhzTVs3yDocJyFirTFrrS03thdByCEeYjNVxA4ob6vv7bPKsHWbxUPvdvSRHWSAliXgRFtbGOXL44VE8LbCftdo61c4hIXlMzWxVRpn0sP6Zc0XFO0C4lTQYmSYBQZ8aiXZ55pH89hrpg/h72qViajYQpG0Jqs7bO1f6gEXyhgTSKsk9jM9I26DM3i6GfEDvDYBEPbFxG7LJZVrRaz/b8rcqCKrnWWQAPj5oeGVc8A7ichCtLheqUOBgHBbd54Wqlb0eXJRNgjF1oSG9zHhnbmjosxtXDK13RrUbaaTqMRuRj0SBIjIF4IXSdO9KC1ZX6WR6ydyczVPGRH5dpZn5TGnZOuvNw51doW/qu6jc/+Bkh1/1GyrdRM7IvSzRlXA4rYm1TTnnz0t7XnScTlRg+rKeBIcKZWjmrzdZlyCE25VnXhIEJmAgMG7nF02bAE2v/ot2jFJK8LROwNE11WWOeji/N/0ZFduLsjjti1XgRtt5tsiACfws6lIyMZxn9ZrGg0vpEzeJiEZIH8CIlY3voPMhLPo/fHjvm0Hnvmiz+eQzObRg6tOTNBvJerH+LEs4gQPHVb1t/YyHCJznaf/f/fGgD9MsgNQFXUiShaQP0s/LYXMLjyh/yEXTP1kPxRcWVyO+hA0aHy6Pqg/onJrhpz3z8gfAPKTA9Ml4l+ql8gwMpv4Ks97lKcj8CKENoPYJeI3ncLECMNLH0Sn8jxibMIxIZts6Nsd1+f9Z519RRUStZPBjLgpAr5gp5FT6FifuDjM/toZmDYwtgu1ySazire2lYUJHQz9/EIOta1/eg5YPpNwTDIG2etoI/3QqTrXY62MmLk0jKNHtGxivJR1yaMd1jQcqDn5l2DnXZapr/3A6H/ptdeudNAfvY8TIxZachXzYhlnpsf1VQMHdpaA3ieWtiQpbcmykVQzXU8dDKA8EGsWhH2Q+z4gGP6FEr8h
 jX8KFzv1
 gFMgIj2UgzgovdgwWod0XuAjJBYMSi4BSovwpW0ajK67Ei7IU5oxlvzoFfapQBy31y+qNXk+LXpFvIsLFm8aQjAv2vQpaXunM9YgJ+ZuoDZEtIsqbgzWlMGoQUlsl5CdorNBisgCiqLZNAZNSw0n3E2gQ+jmXaOIMTF8wrgn1bUnoKvlS71vCUspZWEzzm6Iq/hUwoD4dLv3tG9HDJBygssDJzZzwa2xU7OG+oYIYOIUrhjA2g2ilxM+Bw7GbFqJ48aLynBJfQfEeBIdp+Gx820GXrW4HkG4pqnghgZl+O8uKSq2elA3Ca2TUUIwTeNeie+qtqdVq3ofiYgfGBX/mxhY+zSIFogamf9oijo0WT3Qi6HUlKPL1ckY9kwOUfYZJcjh8+ZvYzxmrYfGqnktzAia1xCJr107QvlJJUTuNwLuGmQkGXIs5fMsUX8Pi8BNFrNtHf6E8ZE3QyrWeUY70cQCel0VvBdnRi/4fQRLUsbIcSkB4eGUI3RaYsX4+wWTmkCKERlPdUf6MS48f9noaL88cdxnoiJyej+VNjEitQRBXg4ZP9BJbzbvWDRkGq4uMVAu41TzaDEEzxalnjs8zhtFkw0eHkWrQylo3SIzgX3YIRpFd2mWHk9b5i37H/O6vba/WTX7q37eMFvouuf9uoO7Q8majgn53R244J3w2KLL8zXWhImyP8V7hOnbQLUoQPr8cNZNxA/S4UEVeGsbkoOVNfA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:13:17AM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 189 series touched the zswap entry, drawing 893
> replies.
> 
> Chengming Zhou - 2 replies.
> 
> Remove them as a reviewer.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Chengming is very good. My understanding is that this is to prevent
the situation where people send patches that go unanswered. Since that
is no risk here, I would prefer to keep him on for a bit longer.

