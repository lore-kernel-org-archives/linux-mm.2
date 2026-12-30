Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E7B6606A686
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 15:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyEgzraX
Received: by kanga.kvack.org (Postfix)
	id 613876B05B0; Wed, 30 Dec 2026 10:18:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C41B6B05B1; Wed, 30 Dec 2026 10:18:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B3326B05B6; Wed, 30 Dec 2026 10:18:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 286896B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 10:18:00 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 967384012B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:17:59 +0000 (UTC)
X-FDA: 85601004678.06.A49F949
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0AC42A0006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:17:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LyEgzraX;
	spf=pass (imf25.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798643878;
	b=LOYdSEOCPRxJhtUYuc4xgK/joM+JvvWDB7gnfB4NDU/nkNoc1HEhEkTUM1+MbRM29XLgjD
	mcc89Pzvx/VEpq4v0g8WNMpOyCnGUVR3mnCt698qXQJDkC4Bnj33U+YEmiQER8H9npqrVh
	LpFmJM1Cwm15ewxnkhzFh72IG2/wO9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798643878;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+7w6u6f3vuEYVPACLtT55tQ1Ba2IEwTfl+xkH+SOdI8=;
	b=IX/9+J0jjacPhC4NFCfwgY+ucFt7E/VUbVbPOqQ8Oc5yzBbes0YOb/1uQXetz0hip2V17f
	CQk0ABNG+nZMBgaXWIDxXQVVlwfYM4qaN1NMpRwB9Vu46LfkrhyArrbhnBAczE9Q7TMvtl
	ZZkaEJqa8VArMf7dQor5dwbCL7visEI=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LyEgzraX;
	spf=pass (imf25.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F1246011E;
	Wed, 30 Dec 2026 15:17:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117671F000D9;
	Wed, 30 Dec 2026 15:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643877;
	bh=+7w6u6f3vuEYVPACLtT55tQ1Ba2IEwTfl+xkH+SOdI8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LyEgzraXNXQTRFXyGU/y4CLIPkcF7/ZXEf0dRjGapaLcnzcknPSAmvPCb+tHxPm1Z
	 by4MkwNUQ+b5w5Ceyo8vnLHuJY6cbjSe3tf4YY4NvUoKlHulYMlESHrfTYqvwDy1yR
	 2k9AfDcuTFxvUuiIyunJ648PLDBrIImwjVKl4LCG0cmJeh0U3t1U4WIbQ0EocYtxNV
	 bmXcIAcJC1Mqc8uqNzn0wBpXU3DRhz7FMAJY3VPz98JmFDrGl1wK1rSf1v3V4qtVtJ
	 IS6Y5myKpZ91BPEdUZPO9XZR7CEReHamnXf7LiMI6elGML1ab6dQ3pIF3lPPpqq95T
	 UQw/iSOSjSthQ==
Content-Type: multipart/mixed; boundary="===============2359549363948275790=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <7b5e2131c34913eaa8916f0179a38dd6018831b2270a8531b009aa0aceac0fa3@mail.kernel.org>
In-Reply-To: <20261230135934.77825-1-moha.bekh.pro@gmail.com>
References: <20261230135934.77825-1-moha.bekh.pro@gmail.com>
Subject: Re: [PATCH v3] cgroup: queue css release work from irq_work
From: bot+bpf-ci@kernel.org
To: moha.bekh.pro@gmail.com,tj@kernel.org,hannes@cmpxchg.org,mkoutny@suse.com,roman.gushchin@linux.dev
Cc: mhocko@kernel.org,shakeel.butt@linux.dev,akpm@linux-foundation.org,muchun.song@linux.dev,vbabka@kernel.org,harry@kernel.org,hao.li@linux.dev,ast@kernel.org,cgroups@vger.kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,sched-ext@lists.linux.dev,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 30 Dec 2026 15:17:54 +0000 (UTC)
X-Stat-Signature: rq1nty9988m6eg83ckyp8on4dz8uik6x
X-Rspam-User:
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0AC42A0006
X-Rspamd-Server: rspam01
X-HE-Tag: 1798643877-725070
X-HE-Meta: U2FsdGVkX1/EHcCYeuUT70BPSNtNl3StSQr4YDcQJ0YdAxWfLBHDwB78uMsvuZu8FTX0cXMRsy1ZtEnjnM4019QTGZTwbmiWAW+JNhB3jhuO5iShGiR2VBsoJEn+AryDdPCUtWh5AN0Y7Nu1lkK+hjWyMqdajas0e/ylnUsrnKxMtQ5oPbny46ZRpFrxpGnyfWsB1/mn0nEcDFtaC29+f+lpSeicx/TcbeS0Q8XD065tyPDgg9Cft9mq+qgjVWzIYpp9wuAb3NagT4WJV6KOfvKd0D0TjOfLJe8hgwZjA+SqGUTGTDrUdZXsHGkR30GWOKFkfqF2QdbjqlZXpCfryOSAQSXAbsui9iWNadgXEyVxFR7gc9uu8Ehyvx4KlFtwozXhhiMVifcqj3wudHGELypTXDQnwd6FHQWrToGth8tYRo9m9Wc00G6t4Q7MuvbyTVuXuGgvJotPAcR2Y8UnYjmjM4MhZp9+SsGNCtvYPn42kH6Ye16Qq+OW0U9CvwRYrEvyQvw5hQBHvlUPpYAtApwTCa951w8n50HOlS4jg13jNY5HWa88tvo46wP2UvQehmvKrxEACPJeRAsQEdWTzKGMVuOhdlWwgtwGW5ShzN46th6BHsdSO3WPb24NHmXCQasZ15ZU1dSxNkzcZfOfQI6l+eIDohNZn3BxFs6vIap1aStbSlfLSvJeMXiEt+0zpDShDm/5Zi0TKFYvSq4DayUZqPtYpmXEvuPB7fMd7+jPwVTRIbHTLnyH+aA56TjL8UJPsPsf5g6ErFW28RycL3GTDH2dEak4diD+EQjbc8Oot7iNdOxGC5S4IocThW87kG14a9Pwe0I8N32vNPmudFL2gk3y3M/tpXdlzYU7kPzF4CHtl5v5/fxjuIA8RIhimuXGo9KW9pHOfHxyZ9j7IvgMQeq2T63Vw3SmgNrBQOIdNjr+219HefkoqYvxAyBwa3RgiriSezSdYLAIDya
 SdtZ3tNK
 bMQhXp/Gx+X5TH7O+hTv+m/29r19FUaTBZ1xSyNQFuPbyWoFXvsiJZjlDrDUV06m9LrsEWp304uwEtZdzdlssiydCK4ifYBE7n2k4lW8mGPabw1JGUiGTws+gu595gb/gZ+sRFjewoCBTaZQAoSsowgtFy/yXp/aefBayvwYKjY6Xfctb7oc0Z5pLFJD3ge/mqKfHsAu7DjQVlBPEYjbOfUH0yLyVFM+1VCfTwupcX7tAdrsv+9DGwVbXf/EZQYaUjUORNFTQq6yrD0nNhughqxhUjkyPyyESB2dgYqDzj4ltqqihUcEbHeL4MwA+PUoHYvV+t+B5Z2C3MIK9HdeZwIsALLRsW1i07LxOmyC4S9QsEAL9NGybPfpnShHPnq0mkzzIMDRMMbpK8H79gY+OwNTb1/4wAA+4xX+K2oqg/XWVYQ5607Ik2WZfOBL26dpopNmZ+6txbTtvaDa0uCbt3ZdKEK8EtU5GIbMhPXMjLsqhYjaacVhkXF8GE6yS1GJ9/A207pjDLSfcNE0tyjCMTP4x4MGGDaC+/tK+TxDy6/VPNfRV3U0uf6oq/iNRgMjHX0y8K2tklNUJ+N3zEJPEbiYQyyxNhJ3KocebKSAikjX8bgNmWimheSIhjWoxtELpETXq3aVAO8JFdV5J5PABLyhQxu2kMfY6zariQ7mUdaPuzPAHrsqi6EM3/fzDDCZBy/zJHcyI8S5mmg8CbmSwlJDBTuAAAyy1zklAJHPZWft6OSTp6scCvmkStapireE1q1F3hEbzvL/1+ps=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2359549363948275790==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> cgroup: queue css release work from irq_work

TL;DR: Commit message only: it describes refill_stock() evicting via
drain_stock(), which may not match the current tree (ce857f202923 changed
this). The code change itself looks unaffected.

>     cgroup: queue css release work from irq_work
>
>     kmalloc_nolock() can be called with a raw spinlock held. BPF local
>     storage uses it, so it runs from sched_ext callbacks and tracepoints
>     with a runqueue lock held, and charges the map's memcg there.
>     That charge can drop the last reference of an offline memcg: when the
>     per-CPU memcg stock is full, refill_stock() evicts another memcg with
>     drain_stock(), which calls css_put(). An offline memcg can be pinned
>     only by that stock, for example after a container exits with live
>     sockets. css_release() then queues css->destroy_work, and waking the
>     worker takes another CPU's runqueue lock while this CPU holds its own.
>     [ ... ]
>       drain_stock+0xaa/0xb0
>       refill_stock+0xb3/0x1d0
>       obj_cgroup_uncharge_pages+0x47/0xe0
>     [ ... ]

The changelog says refill_stock() evicts another memcg with drain_stock(),
and the quoted stack shows a drain_stock frame under refill_stock().  Does
that match the tree this patch applies to?

Since ce857f202923 ("memcg: uncharge pages outside memcg_stock.lock in
refill_stock()"), refill_stock() evicts inline and drops the reference
itself after releasing memcg_stock.lock:

    local_unlock(&memcg_stock.lock);

    if (unlikely(cached)) {
        if (stock_pages)
            memcg_uncharge(cached, stock_pages);

        css_put(&cached->css);
    }

drain_stock() is now called only from drain_stock_fully().

The problem being fixed still exists, since refill_stock() still calls
css_put() in the kmalloc_nolock() context, so the code change is not
affected.  Could the changelog describe the current path, or say which
kernel the trace came from?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52776096601
--===============2359549363948275790==--

