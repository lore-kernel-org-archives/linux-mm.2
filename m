Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 501C2606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQPX6NsK
Received: by kanga.kvack.org (Postfix)
	id 53A236B05B2; Fri,  4 Dec 2026 03:18:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E9D76B05B3; Fri,  4 Dec 2026 03:18:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B2956B05B4; Fri,  4 Dec 2026 03:18:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BC4B66B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:18:49 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C06871602AD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:18:47 +0000 (UTC)
X-FDA: 85505599494.29.399D5B0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 077F8140006
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:18:45 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GQPX6NsK;
	spf=pass (imf09.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796372326;
	b=q1oRdfTZon0x7DjT+f5Z37cw8NhGcxOi1PCKc/FP+4hDPf1rkXhz7huVS/+xnhebv2U9im
	FJ94C0PhtSRP/i5GCIqNN8HZ3WG7nEoRj5T/ucokpbFySblXvbx8Nl79bPBY0D+FlhIRy2
	0KUlK6ltyOlPolq/0H+soRlalwttjM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796372326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OulalsJRMyAyWnL4tR5M2bEfDx0sjM00Ublg+wnc2Ow=;
	b=lNknHfinngfbSjqzN1JgfHcFPsB4TcZkxE0N079g2zoZN6rUtNyBSdYR2GBJQtV+hK5uQj
	6Q6/5xbI+narK6UTmfQE4pUk3m65QnBcbWmrrIiniGSxWEG1ow7dqG2e11e8w/XD2MsoAl
	RUUJAB1e3bzUXTEa5/lVVNqydTILlV8=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GQPX6NsK;
	spf=pass (imf09.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F5636012A;
	Fri,  4 Dec 2026 08:18:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDCA1F000C2;
	Fri,  4 Dec 2026 08:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796372324;
	bh=OulalsJRMyAyWnL4tR5M2bEfDx0sjM00Ublg+wnc2Ow=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GQPX6NsKjt+pasqi+7enw0nccbB+XwMBXRhm0xqOnYRdKy0iIiMGV6UbyrhUy4xOK
	 QLTFDbOyF5DZ9GX56LVvrj2ZtlsD6mCXduxekeJEdbF5QUZvt+zEPQ6GJUJgVK9dj3
	 /Vmh18XqJJ/Ri8jhe/V6Pu/CgZWbFfhAqr04IObky+bOvh2o5+JYKut0ncf2JZteUp
	 sQhlPdi6CyDKIp3e55zs9f7B0zJx/Vav947n+SsSU312qa+9EyGTryhdxa959a1Xej
	 Co2vsosdQ1SP6ZgNLLsifm7UeymafGjhxsHu29ZvR9R1EPx2sVSg4+nqAoZLp3mJDN
	 edkkQ++Drq3tg==
Message-ID: <3c3662e9-d8ed-4a9c-827f-a5eb87f41caf@kernel.org>
Date: Fri, 4 Dec 2026 09:18:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/17] MAINTAINERS: remove inactive slab reviewers
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Miaohe Lin
 <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>,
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
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, David Rientjes <rientjes@google.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
 Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett"
 <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
 Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 xsFNBFZdmxYBEADsw/SiUSjB0dM+vSh95UkgcHjzEVBlby/Fg+g42O7LAEkCYXi/vvq31JTB
 KxRWDHX0R2tgpFDXHnzZcQywawu8eSq0LxzxFNYMvtB7sV1pxYwej2qx9B75qW2plBs+7+YB
 87tMFA+u+L4Z5xAzIimfLD5EKC56kJ1CsXlM8S/LHcmdD9Ctkn3trYDNnat0eoAcfPIP2OZ+
 9oe9IF/R28zmh0ifLXyJQQz5ofdj4bPf8ecEW0rhcqHfTD8k4yK0xxt3xW+6Exqp9n9bydiy
 tcSAw/TahjW6yrA+6JhSBv1v2tIm+itQc073zjSX8OFL51qQVzRFr7H2UQG33lw2QrvHRXqD
 Ot7ViKam7v0Ho9wEWiQOOZlHItOOXFphWb2yq3nzrKe45oWoSgkxKb97MVsQ+q2SYjJRBBH4
 8qKhphADYxkIP6yut/eaj9ImvRUZZRi0DTc8xfnvHGTjKbJzC2xpFcY0DQbZzuwsIZ8OPJCc
 LM4S7mT25NE5kUTG/TKQCk922vRdGVMoLA7dIQrgXnRXtyT61sg8PG4wcfOnuWf8577aXP1x
 6mzw3/jh3F+oSBHb/GcLC7mvWreJifUL2gEdssGfXhGWBo6zLS3qhgtwjay0Jl+kza1lo+Cv
 BB2T79D4WGdDuVa4eOrQ02TxqGN7G0Biz5ZLRSFzQSQwLn8fbwARAQABzSNWbGFzdGltaWwg
 QmFia2EgPHZiYWJrYUBrZXJuZWwub3JnPsLBsAQTAQoAWhYhBKlA1DSZLC6OmRA9UCJPp+fM
 gqZkBQJqFFy6GxSAAAAAAAQADm1hbnUyLDIuNSsxLjEyLDIsMgIbAwUJGtCBUAULCQgHAwUV
 CgkICwUWAgMBAAIeBQIXgAAKCRAiT6fnzIKmZJIUEADFx/tREzUImHrEwVHeSvDFmA7tJysI
 UVrlvrM09E7GIuzphzv7jYmo8n3ANpCczLEVr4G0syYQdTigaZgv3+FQDIIzhKih1IHhu1Ei
 XHlywNWKnQxxQEUNi5Mwx43wQz5XVw9F1A7gtKBKNtfogO511hAbrzagrYajyQacEJ/+sfhZ
 9Da8ltHIXD8pcYaHUfQgEusCgmEd9+KrUwrTbckFKmYq5chuE6yJ4J0EmWknL096jIE6CnzF
 FRslQ3B1UKDjxVsm1ZHfir5NeWszLkTvGFsddFaWTgh8UycESG6VQzKXjjewXu2pG7YQYRpj
 QKm1W5X2TkwWkXRBZTmfmbhxIUMh3+zf5wQ463rSmDN/8v81tdqBtAW6rH/kzg1GvkaTHXn0
 507yEHFzBksk2viAuIxxr7km8+/KARYLIdGtx30EG8cKzAUZOK6WqxtNCsXUJNrVE8CWrCaD
 icoNu7Fs1c5hmPHdSTnU48ce67449DdnO4neLSNhRiGlMHJgfJUmgrxu/hcYeOZ3haWmEQ2w
 uW1Mh01OHi8QZHCEyAbABrPs9GUgccc/4eYXX9hIgxfSkYzn8f+8NuIFPWl/0uTvjgqU29FQ
 SbzOLxHq9439Ox40G5mS5eZXRGxITYR+6TXvRGI6P/264jvflnr/pDGUttaikU+0W+1uxgKH
 cmYbEc7ATQRbGTU1AQgAn0H6UrFiWcovkh6EXVcl+SeqyO6JHOPm+e9Wu0Vw+VIUvXZVUVVQ
 La1PQDUi6j00ChlcR66g9/V0sPIcSutacPKfdKYOBvzd4rlhL8rfrdEsQw5ApZxrA8kYZVMh
 FmBRKAa6wos25moTlMKpCWzTH84+WO5+ziCTsTUZASAToz3RdunTD+vQcHj0GqNTPAHK63sf
 bAB2I0BslZkXkY1RLb/YhuA6E7JyEd2pilZOrIuBGl/5q2qSakgnAVFWFBR/DO27JuAksYnq
 +aH8vI0xGvwn75KqSk4UzAkDzWSmO4ZHuahKtQgZNsMYV+PGayRBX9b9zbldzopoLBdqHc4n
 jQARAQABwsF8BBgBCgAmAhsMFiEEqUDUNJksLo6ZED1QIk+n58yCpmQFAmfIHFQFCRYU6J8A
 CgkQIk+n58yCpmS2PA//bqN1LfcotmArgElsa+0EGZSQlYgK48pm8WAeTXTngudP9IJ4SuKY
 HR5RNjHcBeqN+Me0zxRqYzRb8nGanHEkDyf4Im8DQM8d6vbyU+FcPmG4skud4kgS1zMHnlVd
 SXfSIwKC/hKgdHG8aBV7545Lz9X6Iohea+94wneD0aw/hqF+QWewGZhWJriWAZtvEkzNjQOi
 4U9F/trLten/x7bpphDSnDMKJtITbtzATT1Dq7o7VpIUK1nCTQALMuMjKCdi8OdU/+V+R3O4
 0PXWvX8qrvqYapVbZ+9KqT74FsuB0Ya9uXwgBF2Q6cRuETZk5vqaqKxzqoQZCO8AOz/58j6O
 2RHNy/mZEN+7tJ5Tsq42zVJ4jxsT8b9YplavCMsnBgDeRWhcbYhCyttoL7nYISyWg4kQYZ/P
 wIV3OuNv2f8iKYsxNsRuClOAF82+gvqOy1/1pprFjy8uo2pkoOrb63aOP3vO5VHnRKgra6dq
 NcaZ+c6J4H+nEJGi2SkHAUJz5oBzuThvPudLvPA/SK8sKoM01IRxSihev/S/5WLazXB1PGem
 OCbvzC1IjWJJraxiDJ5IygokapUa2RP7+WBR22skQ3SSl6G107QgWKSyTOGWEaRmV53vxQLV
 jXuCmzSSasTL60zq5yGrT4/DYQVSNEUiUbG4pYekxJujNeEDkUlky0Y=
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-9-a20c7610600e@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 077F8140006
X-Rspam-User:
X-Stat-Signature: yg4boh3yocp6hjrid1hsw7s9d9o3mxsk
X-Spam-Status: No, score=-22.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796372325-422319
X-HE-Meta: U2FsdGVkX19+nas7ROrIGKOM1qf1FC6nOxzcI0XInGH9V05/4+hn6qUm7UA1ReI2pymhh8ce2xfFT0xSsPG+bi1t//mb46Q1YwN+/CwpukOx7+GmO37YIaFJJX1vRfv0WNTXZqi/zjSJFyqZvdWKX9iYUywB5JARHbGSUECnNIlTf7dssw7ISA4UAql5cqAZEuHGHs7ek8slCotncEGI42MSu4NxYzxGo8LsYt4oGl+Pk++BE7mbIK4FDhg+zPSLUgLy5LP/kDbxO4bisYIyjswSKQvGAa3ohl5wOlyalxZYjSbPUDDIBPGDlE/2wPcFRyNIiHftd93j3m36/kmvd4bjTVaP/ar9vzR+4oqeGqmTV1DfQ4rniLfjgGtXdFuCv8/VbLiXe3MfZPP8Lu28PT2rGMX4qx1dtsjx0ADjv4cGK8vvU+VivNenz+EovohIAA/o3bJApX6u2G74OcS89nVQ6WIZdRnKv5sD0bEmYA0Xxa7Jvhc8caPgu/1wii8JCxTVJS273ahCcc5ZNQ4YX7pFyCInPuPJ85gAqbN2kZSQRFdIMNVIrKsyS5K59FUqot/vi/8R1vfzfwjmhT5IuAna9zq2G2TLW1FWpepvu02IB6fHX7VEljJ2dB7vExkOWuJZy8+OBee9KjBJKPoc5dFV3ZjbluV50coZgNDbBZppV13DfXdoujrC0yOg3AsnPEp3WE7xez5qZjHK4Nw23BEVafqpMnkxOJ4E8kWUW+gr5SuRpABcdvH32voD4Xl+f4ji0bSj+dbhdLyladKsNgxlgXWn0rXEGbEO3KLiA1m/GXBreKN8OLfoIEawyTqONb9aIuMSu+TcHuhD0e4sWDckEwVv4jPpDuEZV0e+HR/N1HP58jwMGr1V1IwuhX5tK5xcO31ANvzmkmOJQlRkBRRGaYZGYXR1Q/osLbxzyMYSq3fv5ZCCXDEMCACtmkIIJYcNCVFJvEwPymq57Ba
 KCRWYqBF
 PjHijIDpLN6KCqYxnjRq+bUVZ2NmxEgsYdemZG5JdyJS6tGfjvf/9uiYsb3ReQsihUHM1SKkDc2DECsDHsqe4luvBQgybkyrGynfdTTqKn7aHF7axm1l6lR5gkoz3BiCgUEPrpHqCAfvifrjyDp5w9yfX84g9813MkfESUxndlj7XVzbjcBn+QNDhUXiHoS3KdS5IAHxGBJ678U4pkyqlf4CsgJrd1Bx//yzaWcB36797PeAUOvWTzF70JrtEFxYwV5qrv8tB2aO4O7OEJm18uLyhDRiUbRyFufTyaLb5U04ByThruqLPJWpzJnPZrbYiKj7FN3NNRXcfLCdCRhxJDv5tyoSxTXyLzSkUcIibB/1ZIJlHm7KtabY0NmpxNt+x23TRV8SnYaGACt2NWPdsHzGCGxgI73kM4jjyZD+HITKXFHCj7FO/UEf4wtpAbirVlDdRAbtzbFLTfrtamCMfeZU+ppKw8XFYN4H9qGwzcpimAGH0CiUhuyobKyR2kcVEwkT+O2R7siiSmRAhNtrAY29kNG3PaUBSzgq4kc3D1E3196EIBOpzaKXM97Vz2/TnRXb23T6kDC4/UMdrp3Ub/THOEdqKecAE8remwjDAB4gHqlIHOZs4wAE5/KzBOO3FfUxVNfMfEPopajTZuSQ05IGkxm0HFzbbnBqrzWpAolEaxRRK2ZHMrh3Zhoe+OpMGlomwA3oX1VrEhLB0n2bY/4Xzrw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 19:59, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 333 series touched the slab entry, drawing 1,487
> replies.
> 
> Roman Gushchin - 2 replies.
> Christoph Lameter - 7 replies.
> David Rientjes - 5 replies.
> 
> Remove all three as reviewers.
> 
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

> ---
>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index a4843d383a39..739c3c142c63 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17844,9 +17844,6 @@ MEMORY MANAGEMENT - SLAB ALLOCATOR
>  M:	Vlastimil Babka <vbabka@kernel.org>
>  M:	Harry Yoo <harry@kernel.org>
>  R:	Hao Li <hao.li@linux.dev>
> -R:	Christoph Lameter <cl@gentwo.org>
> -R:	David Rientjes <rientjes@google.com>
> -R:	Roman Gushchin <roman.gushchin@linux.dev>
>  L:	linux-mm@kvack.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git slab/for-next
> 


