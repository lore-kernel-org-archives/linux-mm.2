Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DA38606A32F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6y1bMPq
Received: by kanga.kvack.org (Postfix)
	id 89A366B05C8; Wed, 16 Dec 2026 05:16:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 823D66B05CC; Wed, 16 Dec 2026 05:16:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 713C86B05CD; Wed, 16 Dec 2026 05:16:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 45B8F6B05C8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:16:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EC51B808E6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:16:50 +0000 (UTC)
X-FDA: 85549442580.07.A81A05B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 2F9BA1A000C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:16:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y6y1bMPq;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416209;
	b=0Pu3ZoodSoojZmjP/pnhquKvyPkOy0XC8mtUZwkTYr/NwBg2gLtwPNnJ8ggLyEnqKfLWik
	9HRxmwixx1aTUb2NQ7xofj+UdGKuVLPTPayz3cjo0NZeve7Nh1RkfbsjFjW5F8rUuGal2B
	rU4z++zKszC3nF/0e29AKhXAvGoEX/E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416209;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r9lzBMtYVzTe2YCyLHMOgFAmBcmsheFYpg/vPKF63LM=;
	b=zhw/EVGCT9V894gwIoHwdXxzIy4guC7eUuwXPrGi5SMog4WIh8BAQFZ754oRpIJgIwJcdY
	Y8D5uvWj9mpVGzCwiWEIC4i0IhqL+8trW/9P5jq3Y8Qx3XAsDw1f9tl3bLjV5Cy9x13BCC
	8LKA979rouTE8Q0DlwL5W8yv4/S2caE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y6y1bMPq;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A265B605DB;
	Wed, 16 Dec 2026 10:16:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFE61F00936;
	Wed, 16 Dec 2026 10:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416208;
	bh=r9lzBMtYVzTe2YCyLHMOgFAmBcmsheFYpg/vPKF63LM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Y6y1bMPq3JUQbKZcuOzzyNF0s5qMHVcV6N+L4wF5pU2o971daSLXKHfQ4FAACVOFz
	 bk23SbyEFZ8LkcIeqXDd8H425mGVUB/qZQY7M78ytWPD4yQxOqNbih1iPDEPUtVcBu
	 1sVNSmpRSBoEVAhPncaj5OLTY15fTWx8ffiz9HoyOqcxCQaG4tqS2zTytncPYW4MW/
	 Rhi5D+q1sN66X0S2j1wixq6GlNIyewiGN+Ul0XMrUcvSJHSpMWQuQfil3leUVBmnHq
	 hpC1MmYN2GW4tGyw58XyJN5sGnO5S+ysovtMEfjAu6xEfcWbQeB5Of/dsx4CjqcWHE
	 8EEnUrqR4e5Tg==
Message-ID: <22b9368b-a440-4ed8-992a-77cdafcac820@kernel.org>
Date: Wed, 16 Dec 2026 11:16:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>, sj@kernel.org,
 akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org, jgg@ziepe.ca,
 jhubbard@nvidia.com, peterx@redhat.com, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, tatashin@kernel.org,
 pratyush@kernel.org, linmiaohe@huawei.com, nao.horiguchi@gmail.com,
 osalvador@suse.de, gourry@gourry.net, ziy@nvidia.com,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 hannes@cmpxchg.org, surenb@google.com, brendan.jackman@linux.dev,
 harry@kernel.org, kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
 weixugc@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com,
 pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ubdew6pwrb3fzt34ygko455yw6ew7o3x
X-Rspam-User:
X-Rspamd-Queue-Id: 2F9BA1A000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797416209-843708
X-HE-Meta: U2FsdGVkX1/DV109uVUu+XTyhCeA8AK8FOI0gzPXXV27b0DXU5mrQEhMX6IMuMr5k1Zwm2LUMB/+RNE1UzairwOp8KwrVItZujX9sa51/OnfoA5w8akB0i4fg4W6+F+ZTenjUre3mrOysbWRPWpDhh5VyTMkyfJgdWrhMsyzb7dfswpKaZDfhZYpo0W8/+8T1MNQuCImBsUFES3DSVRwWIpW/IrTYwacd9T0keME5RRi+BCAZ+hEfmMZSyQWRApuFyGWsbMGpD85Sd+toHFUWBXducZx2WqUQTavDMxCxhXh6T5YaYOeDf+GUk2kr/UnehRQrpTXb6/4aHQ5mVCzAzfPsT+U0ebxXjMsYFumpxp1qXEpql/mx92qyl3VrkR3IlvAEV72p3cT+pYez+izA7kFi3JAdRq1CM7C8oGwPrrr7tCJg+0GW/TBFP3+6yb5Cfb3q1AciPFORpEFkWYUUuLoyptf6rpFpn3+Dj7VhZ7/xoXm0X4BTcQCEUG5KoFzsUiiNNHmdC45MS8hMitemHr/JP0+zquZj4y/LYRiCptrFeK2KK/mS7p8iON8u/ZgLZ9zPwZBzgroVxvXFJYML8962mkNG2l90sdu+y39Z49VHpPGScrFdVjnw12t/hYd21GyHtDiGKAroG6WkwB+c0crvURBKg9elrVYaojL+SX0PD9CLxslID5a1silg9Bog6ZzNhTSVB2LoOQkqmJXaaNpfbxl4InVkPefZg7l6ljuRin29jSjATwQFDKMCgxSBMwRFy025orDa92DU1P41HPNmd76IgId2MJsO8QO+VP6EUq11wcgJmUqjrGCWoGBWZmW5s/enhQEg3IQiHCE+LB/704dg3Ukk41sWePGkOmQmbAsGANKniWACKgrcu/3Uj3PSCyS09e78clqJarTPdwE1CzPvKkOIVFIU6Bk30qPdYK0fcoaVmyjOzLsB+mEKeNkJOoaPnm5vY+Hts0
 F3Zm9Cy1
 xQAip/RP3p57/GJFnUwzm/Y0pRQk+FzM/Fk5YeMZ1tclFJuGwYGDyufnGQPIv+kmktz/MQYJuLAMVHVcS5Mb+S1OEAvdyma/pLJ/CEOFzK0wP64/taSKC0bafNtthPF6im1iG7PeB0l2Y2rmFfSK/W32hEZ7jdcNWFOoB4+cFFjsRwRAXkVapVpxkSzfAZRBCf58bZUeds46ZwYTO5tW8usptYw44xpg7gPjwJ4BIcp09upQsvy04laXSRdM7jnCzGvnk9T7Tvc4F/23bEC9yb7AVInlPl98b453BtYVlEg8oe7UEXxD4YAy/fK+dFM58BFvVBqRRvQDCEJh1zX4CTaX/LbU/RKdBIS+foWEvEc29sT81U8pZM4K70PomBDJS+mKgwwrpfMzikZIrAAwHE30T4LQUK0AookB4/JvDKe6LY7VZSfS7Lyhv8baVzOHZjritSaeZsKfyBCwYp0M7imBfwupLEoX8N4o1gthSSId+lwqu/+W3kcae3GfVFDxDqaV+bNB489ESvTmRrCqBixg/FXnXfCVHQ9lSpFC9t9Vpo5h1GQpZOR6F21WTKeKvg2SZ+Wp4CsiCfI1SM6U4liNhEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 12:37, Georgi Djakov wrote:
> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
> specific zone of a node, so that occupancy can be rebalanced between
> sibling zones of the same node under a user-defined policy.
> 
> 
> Motivation
> 
> On single-memory-node systems that use ZONE_MOVABLE for power management
> (e.g. phones and other embedded devices that offline and online memory
> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
> node badly balanced. Offlining migrates the movable pages down into
> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
> movable zone comes back almost empty while ZONE_NORMAL stays full of the
> displaced anonymous pages. Allocation requests that must come from
> ZONE_NORMAL then run into reclaim even though there is plenty of free
> memory one zone over.
> 
> Nothing corrects this automatically - the page allocator fills zones in a
> fixed order and kcompactd only compacts within a zone, never across zones.
>

Hi,

as I replied elsewhere, this is a generic problem and shouldn't need damon
involvement to be sorted out in core-mm.

Maybe some of the ideas can be reused to come up with something where core-mm
can handle that on its own.

(there are similar problems with CMA)

-- 
Cheers,

David

