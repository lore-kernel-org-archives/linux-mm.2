Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3881606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR1sLTqp
Received: by kanga.kvack.org (Postfix)
	id E9DDD6B05B3; Sun, 29 Nov 2026 15:29:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E766D6B05B4; Sun, 29 Nov 2026 15:29:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D66976B05BB; Sun, 29 Nov 2026 15:29:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6599C6B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:29:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F162A1A0808
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:29:38 +0000 (UTC)
X-FDA: 85489297236.11.40C6D9E
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf26.hostedemail.com (Postfix) with ESMTP id 1755914000E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:29:36 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZR1sLTqp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795984177;
	b=PZBgjASn4yzUZIE6GNI1d/joycaU7wLD1nLUuCG8BwOxgs+tUZfNf73c5sksSkTD/T9jQ+
	BYfphYg3N2p2EAgoAZHxDoPVbUo0dIkzeSJ5dc6g8w2BLp1V96E3Gg508/vap8AiwCni+S
	gIPg5c9MQdhjccl2VI9/KvOohFt3vsk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795984177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
	b=Hdp3orGF9LAWgdiAqHhVt8WXc2ciSXG6QFeqeDQmiE7RT3cqfNxNSyfKYMFhOPtyN8hIgR
	qs08cYazu0R2rsj6W2zlFLHNSlF555PDleZGy/1o4u+aETDaJH33oFNKSkQQF9oPRFmWXl
	8GVKfiZKdQPlbmmBuQUESuraYEkWmLY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZR1sLTqp;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so6448372f8f.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984176; x=1796588976; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=ZR1sLTqpCMFvvLQy25rRtPAofD/53gbIerC5aWwFczszr8+J0YdmDU6C2LecPwVY+9
         dV6cHejFwa8e/kFzNpz76M5hNd4q6YFBNOjHrMFZDmSW10CjpR1VYsdpL0fqbIjmsMU8
         /ZL+G2gDblyM/PcWl1fFXDYpfXtUf/CghxtJgGiynfEgqPe186Y5sbqvNeqkuskmIP87
         LDn50SqhoUR/Izo/y++iKEetnpofoV9Paf0UgziZ1sxGqE41DZVipfKYX0BqayVKTaNn
         IS63EQEfPlHSCMSxU5wQCC5AaNZ7623mzWpQdZ6z9LS2EHISuQQ6nyChNnK8wvN35OvM
         /bQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984176; x=1796588976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNboyudNu0fBR8wqDvgFEIhig6kvxylklVzDkKClRBA=;
        b=vZVp0AWNM8bXOTRsjp1PgNt2BF6PPBNl55MnupTh8qxwrkue477EKyQfonbg+r2zkp
         oliDXRxQA7/Qx8VjLMsIZ1BokslE7mBiAHtFlNncsMf0cwIR4PmbAi9nft/cIweqI5ka
         njSkpj3fJP+fyEVVX0SyDieQcMLXQsy8SLZzJXyfRSyPM0UOgGXZrji4JpjbJDDTpt+l
         MCVPcECkHTg96VDbqC0hj5ObEVWB9d/CnBbF/k5WN7DW5N7qFqGTOh9xp/EYJgnenrkA
         ZcHfYAvNSZ2zFZhRGTrjXGxIMzhVoemHTgfrtzMhy4rdZdffBDX08u4dHe0KLkmg1S2p
         vlcw==
X-Gm-Message-State: APuU4Z9lycP94SDIYeHe1X91CtA12QMhCDNr4XvLUrIxezN4Iab0ZXBl
	7vst2vNhV1S5BCQN35W3eYkr6BSY4u1qXOFF/ohWOCaBnUBTCFPuP2Zy
X-Gm-Gg: AZFdTZca7ioFcTz06Zdr59lB9Oc8Ri1BF8W48eyFF3i3P350MinsLUVAA1latSACpnx
	W/JuF/iYlGVq0XaBw+jSDaZvifbyF9oThIUxkapvBmjR5EWhGieB8qAo7hlyrQECXIp+xwfyuqt
	shB7QNkl2k64iRYyOSGhGddnr3GJ4FMw5GRLh5psaHoW5qFvSRk3H7WdcE568JlauMD0mOuS7J0
	BUfAGZPuUvZ8iKYcHTYkR7x9pEHeG52sonJcLIibfIJ7QYF3ctVinDfa1MapDhLbIjq2bpVi/Rz
	qeLZK6wdJpPfFaHp2Xi3BuZ7NDB2SqfPPM3wF9iAW7bZcP4qm1ExQ8xBPsB/IQSGFBPxLiNLOAI
	I5eZNZelD4lAXTBLwGoQekTiXcAepCccAelNDNkcFIgoFUDG/XQY8oLDKBz5oqqBtTMEWNp1Uhr
	mCKQ85htYz9X88T9HX1n9lgZhTKZYnDjogOAXKeecDbBM3wraz3JFY7lWKIAAijDQ6FZ74GVVCz
	/g3VTmunjYjv9A9PWRVy0uxeYq2AQGRxnbAl0c1BoqTDTU88XSjcu2SELDXZuL2aleAXJ/HFx9B
	XolnfAqL1cSExvMTX7czsZg/
X-Received: by 2002:a05:6000:481c:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4abb6d04fbdmr57320250f8f.45.1795984175656;
        Sun, 29 Nov 2026 12:29:35 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b5f6sm56593387f8f.34.2026.11.29.12.29.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:29:34 -0800 (PST)
Message-ID: <834f8d8e-902f-433d-8cae-bc543fb2a457@gmail.com>
Date: Sun, 29 Nov 2026 21:29:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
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
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 63k19561qxqhnj4ojmfmtf5wp61kf7ya
X-Rspamd-Queue-Id: 1755914000E
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795984176-140932
X-HE-Meta: U2FsdGVkX19uaN1x7H45NVR1vmsfxEoKxNxwj6RQYgbG8jjcc1yKqEGsvFOQ+PnL29XUVDQRGXxfwr8PE1SZd3DNKEocVoZXJfSGkvZYlFHZLa2MXah9LcuxOwWlpRNsSuOt7ZIn3hDton6m/XjxCnDEdDq0eBKpHzBnRtiwI1ezBZ6fBSEDjUNWsiXPsQnvNmxq1YaqmaQWLrRGRimXgrZmTP2sXusFgOkH58mEXLCFqvVcY8vNhJ4E9k+BbhFmByLLo7NHTDq/sVW0u2VgpD8rbXmirRJVmg8m84Dtq0yKYZEl+B6PCWuoV9EsGwZ/1tnp/Hfn3RdyHi8JkX4Pil32NePVZ4M7q95wCOC5eKJ0TBOL9M+U3Y+XDuMIVYJ8Qp3sk6ldgKjMr8KWC/DU6X3SqbTWWoD/UQDsmrXGdEG2iVvVEpGH60rssDPCKBzdKw0JorQLOtbD4C50LH5lS2xhyzZP5FmuBOQjNn7R6TrhKcJz4p98e/UlobshiTuWEjCmRBgSTU6DbBv0Ko69Sh3j7O9tzP9A2lf0Na/tgKvcaNHOtBa139RCvO4BVduums+QE5x0VjS8fGygjPsBjErz9y6cmfQ9jQZW/rXxBBNFMF4sp3XPhGaxlHbqEFgmpqSGr8jQB1kyF7JM7kRTOiFNHqTzAjjttfDJqYNbUbQD5bL6hrDZrmJxGubo5nsUjMCWiKyaA0a2ymD2uWleMIBeYr3U9EDvDl/KG93uaVY/A6IKiLBYf/S6qWjOz3jbCRc1q/fKBcfaNGCUGcG5VFCn8zcWESRbKDJrDDl3tfDULHEIlkVuarHfda9MbYR+zQvbnBCyGJORqKw/hC7FVKrk0/JQXNEBuhfXe8hGl2fySyRrWAaFBkCVzlxec8yEJE5KnU9y+WYMm/Gej05PWGBOjV+6q+Ycaz7KVW94u5TvvA5/oPCodx79FmFVQ539rKDy7xyJCYHgJWgYc5N
 Cqes36NY
 /vR6RhTnPavZUM5OBltiBIbFLqcnMkL2Z1ISfb0oTM3LDkuJItL8ro3s1Y5AulcHywV0wd13JHqPFLbqHEXFPfDv6+NSSOwWbhrsWnVscWva1P3YMjHB4BDVzV52fo5zR7HJXWNBdSD69dMKWtlcCYe2huTELyucX5vH+jMnRrSXx0WvgF7LiogNk+M/0He6B8gcGZk03MScqf/CM+bzVdZJZ/ocSffsIEWC0hgx5CY+UqO+18bmWg6PlF/pmqEa+z1OqamYCt3HxgpMdTPyq6oxUEvJuAkxxcu1hJTBAHoO19zs5RLd86lv+RGr3Thj5okkYpjEvUmvqAyEsLvvfzn4MUTu0CbA00xtmxPeJBp6nP5xIlRMbTf9Z32iONrvdXkibCjbvC9KYBmyp8YdcD8k/CmP3bRMWuqvX0T6xD5oY9xHRcDA4ZK/K7KxcfBsNisy/K3Xu0WJa5hW49BoeQYcNLluTN7zPvKj/rJVIWlVmdbFxJIsxAPBQa8PMhclTZJbggzYmOQolPAva0I5oP9t/pr3KvlK9nOEl3Mary3asBtHdwpQqGWk3P6n05d0r8AqHZnU6fVCnu4IvvFjad3vnyvUwbMbGBwTL9bTZKcRW7zqEd/B8Ys0BoeyUdvglMCgf8vDJPMSrYCFAJfcQoVAiDyB3Kj7U0nzKI1qSoKllL8FjMCCal3xsPpa7xX4R7JKf+aiYkV5Zkbstqv/OpnmX+YdPBFzJphG9pefG++UUu1i/zk0XVYi3l8eWzCIb8b+P+kQouN/BItQCVkDiB50gasCJpGlwY6RpYEJgi0p5NXcAP5dMoQdN5xSICmWedA1duodYqr267gPeeshFXTv7zG/s10k8fCNC
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

