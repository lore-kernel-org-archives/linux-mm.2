Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43ABB606A338
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 18:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FjzFQSbX
Received: by kanga.kvack.org (Postfix)
	id D03C96B05B1; Thu,  3 Dec 2026 13:25:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDAD86B05B3; Thu,  3 Dec 2026 13:25:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF0736B05D8; Thu,  3 Dec 2026 13:25:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9828D6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:25:11 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3E8B01A07A9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:25:11 +0000 (UTC)
X-FDA: 85503498822.07.8E494D0
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf30.hostedemail.com (Postfix) with ESMTP id 27E088000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:25:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=FjzFQSbX;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf30.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=mhocko@suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796322309;
	b=g/0vI1FGYcysv5Goot3D033GAHunUIH3zj+1JxYeYNiPOjcIvsk8ODfKMpRmZfMRDz1Vuc
	lVriMX1iy/rnogxKpFI4pgLUenXEjAYpjljkK4zvkc4YMq9pfp1zTj+Vv0RLTQlpWhQ4rv
	DTP/EMOIUj25bahgVVTG1E0iU6uGn1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796322309;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xZw1QtZhj1pQrc9rNYsSo/3WGyXd3RkiHw8x4sq3TKc=;
	b=qOqScQE8W6+CAf/TFrnczPIwFLjck7p2QaStvEbg/YpgzlQIeyLLeOfU+Obbv8Ry4G9hkq
	vDvxzUKmDiWc8x0itOkH7h/eTuMn9aaeVdinu5SCMQ5XpfRIhVAar7BcJEHU4m5+xVvkkI
	yY3R3Qb4cJjLg5v843gqcF3kuq7bAio=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=FjzFQSbX;
	dmarc=pass (policy=quarantine) header.from=suse.com;
	spf=pass (imf30.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=mhocko@suse.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so89444f8f.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 10:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796322308; x=1796927108; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xZw1QtZhj1pQrc9rNYsSo/3WGyXd3RkiHw8x4sq3TKc=;
        b=FjzFQSbXIA6VPlx7tuzR0p5p82IRv5mkDdydHMpBg5l/C7GU/LKNnpWgjcZHTo/Te8
         GQBhIVTADiwlMDB6BmLUb1VrDXUyY3g+vdFjlQ/KC18h//CvQ1QPtsDne8mjS0xJR/qV
         s+HV/6gT/o8L0LUJU65uI58ibeAfNrO6P258uayi61If7OI//w3Eg4+qAOqT+uguPDmj
         pbN8CKpE5HSCEx2yejeWpSly4POp76OvFKOijpsnMBYzlTVwcmypXZlXMVwoQpmrX2Gh
         gwoIy5xmmjqyaODbgLgswBqJIb+X45n+/+qYie1BoDRnvPPRRIRU8DRtijVYxEw4ahcN
         k3ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322308; x=1796927108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xZw1QtZhj1pQrc9rNYsSo/3WGyXd3RkiHw8x4sq3TKc=;
        b=XRATf8u6+Okaeid6ygyfh9NrbWIe9nDcWQE6FAOes/dDGKXTfFWIpEwA/ScF6r7CWc
         s3mnmU+1CnhY3eYUy8FdkDmfoGjNDqx3n/KC53wDZKh0WVVlUlguN86Ld4cYndMOh5iJ
         pomEYqQwe6QqIR6daKyMRotOVgKpAusD3coYiqLo7+XNJ9QM37uhixDg0WMRcSdrwfEf
         mfA6VsRvSiHKIYF8bAV2rrdiVhrTn2mOAjNsPw7FVGldzGlcdrN6YOcTjNzF5RiJzz7h
         4qIx4cCv3pZby5fw9COGHRhmq0VZh0x24YidGR+woFSpn4VX4BdSyBnL/y3PcN8BZB57
         AQ4w==
X-Gm-Message-State: APuU4Z9GfIjkpFYsAEsJQ0CO52liZmOkhBpboB6JblWU4qkfsF5bqI7Y
	YOyXYJQY9B/4eThX3Dy95dUCxygdevCdP3npo6lPCc+e9wfSZJ1s+X20LXERBKlaJLM=
X-Gm-Gg: AZFdTZcGg+LvMOnlTy3j3d/PFruwusbgCNBcltrwSvHmntlt+7WFgbEdmqwnbjXYGRb
	e0s9mZxFZiP1djvBCEi2PEkZ+HJwI/zviCzE5nTh1iIzQ1KUf0PP48+Y2Ldh84VgD9w/UOQ6A81
	6+v4C8hfk9+RSSowgyDCha/R8nN/jJkXQk+g1RlGV2qjocGXYbCbdhlvrsAfoIr6WnQnevhDCD9
	YNoWkOcSbBj+ZRikToyLhOmG87ccgmI8+NQ3HhvwqedztufxKsJbLaQg6Wxk5dsYf+jfOybTv2t
	apdvbFAkk8TfIxhyhNQ/iTgYGPdBlaI4VXvmd13UJBf4sus4LsxNqxkWP8HJthzD3YzlU/sgeMy
	GG5JsO8petrczKzCPar/03DkrjBYzbiENjnndH4Ed81Sd6pQSSSYx07s8Xowpcmx3x2v5C7F/pl
	9apQSk95I+A1sppK4G9bV5YdQzw75jeZoDnQG1dbcwd83YKzJDdsesHBI2r0+LP8Br91iDdM3dm
	B5xrzW3Kyzsr5WapptLAQJgnqSL3yuMNqidCkNWiv2FsxVYRNykTUmeLws8RQX+o0HlxEnGkT94
	7lcuVU9K/CCg3IXo7j1Sr9z9++Vf0N6O8lW4dnROUQ==
X-Received: by 2002:a05:6000:29c6:b0:4a9:b2f1:aac4 with SMTP id ffacd0b85a97d-4abb42ea141mr58252583f8f.22.1796322307782;
        Thu, 03 Dec 2026 10:25:07 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b05a7sm730488f8f.1.2026.12.03.10.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:25:07 -0800 (PST)
Date: Thu, 3 Dec 2026 19:25:06 +0100
From: Michal Hocko <mhocko@suse.com>
To: tarunsahu@google.com
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, dmatlack@google.com,
	Chris Down <chris@chrisdown.name>, linux-kernel@vger.kernel.org,
	Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	David Rientjes <rientjes@google.com>,
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Kairui Song <kasong@tencent.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Wei Xu <weixugc@google.com>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Baoquan He <baoquan.he@linux.dev>,
	kexec@lists.infradead.org
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA
 (no non-CMA -> CMA migration)
Message-ID: <axG0Aq0mUmK82OuC@tiehlicka>
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-Stat-Signature: xzf9ehjdxq7ufhz7eea1eg6cgfmw75ad
X-Rspam-User:
X-Rspamd-Queue-Id: 27E088000D
X-HE-Tag: 1796322309-217715
X-HE-Meta: U2FsdGVkX19Jhmfw96odNLBTXGvx2iZEidtnFIWalm+RnL9GCoI1Cnh+NYrJ2LqWOmOeA5lEuuqrgZ9rT13CX9eph61aWlj0Ep0Wh8V6IK9yJSqq9lVuMzqHBtNWHAsXt2T3wQuiAhyq6HtifkUZwl9iEYKtw48YU+9raF5Ub9PZgmd+QkmfNRZacZNEyczc7w8Faz2RiBPsU1dc1YJSm+cCDH13+o1z8LFVpPGl440Gvxtdvjp1ncuvuTrJJKCIXb+c8Bpdf0CH470FF7t0nNEA+2Oh15A+aj2Jv1q72E+kr/UcKne/W9o1zQJ7cyX8PGWaoFZWIF+m6LU3IwaOPz48Imj1QFA1XcHsJshkLxz1FeS48eOxNkGg6+mnCq7W9YU1zAso6xJuvXOt7H/QRSqcpCZ+iwjsAQXat10Gn0cBaFvL4hY+ymCCEq4lDMiQTwlwnXAmhxc035ELLdk5tmvwX6pix9HdBu2Pjx1H7s3ArQQhtS26qPLl9atX/1nur7tTBZBEdMrDVOwojNoDTrs33ZSUgNhbGExz52ifBtpyOo4Hu61SEbRNjqfL8XkCL6ixwCepo1QV+XA58S9o5o6nUd3I2OSDplv2Thfj1sIj5mvsoKJtbnnicK184kubk4A00Srjny0ewzh1ddX/Ne+ReVwS/leuMtkgjDbh4gdyugb8BPA9Dq5/LWSkVX2Wd9WdqtEQpdwCoKzVyexOdcLdw1vvzzKLBhrPgjUJDLIl65MqgHpvtvvzn13roW2vCEpBST8qDRn04cv203PtIEogrlvfxpmt/b7SEj7UhooNJN8rKBgl2trEJJGcsvqh3WE8Ql+j3TsnBn5fOrrARjZ9wxCIfmtc8j2Utf/x9VDU9UyoaOnAbqoJUzmCkDG69mhivMN8ULwkKO/iQ2I+r9PglVoyd6uTmbWcZw43F5gyYZzuqoETHf+AJOpBNFOAkZmzXyk9gO5Inp3JQnb
 lfORxB2u
 zw6rMhVJrU3oz2xswKyIBZtkOShHnCbloJU6R5T3cCNM0eI0zj9xgaO8pfV9KhgJ4ISKoDITVSKpeqA5gPsoikNQfJa5l4vb7LJRV/Voi7B6eFYfig8rx8TwW7z+uDJ5O7jmfRHPv04zKHifzw3heEo5D1jooxHnBsydTwtcZ0toAG+NczIzrw1Z7kOnN6JFFwG4DrCeYBHizVWN76GHAkSzeD0ILXBf9SGeWcW3Ntpb6ez+tC+pwhaBpmy2gvzcl8kM00eWduUdEjNwMsn3Vyk6ZvWD5lMfStcaZiQu2kyjlIPInETcykxh4tvnLhOVVe0n4ZpGz7gXdQq2ST2CI6aGxins3kQAsN8/lvQdbzbTK1CK5aQo8AK3+6qbfSmz+fgBwP2sWNdifY3tUW7n91F86vVUv+hwgVMluHknCDkDtWDx2EPUT+UdoVOEfl1j9XKbqPPXkLjQoxthVbPyF7YjaKXPFVPsE+KwnTxzn1aJfnCFdKG5Kwe3Xf80xKJOAM93HfhTC3YYiGC0THo/blhNumc77D0BvIiS4o/VqezRqPnATQSmjULPuzfKImKVkNZkdOwKF2SVYmGXhhkWOMKBo8JmSXMtxsbzx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry for cutting your message somehow aggressively but I suspect that
with the current CMA semantics there is not really much you can do about
your problem. You have reservations and expect you size them to your
known users. From that POV you are effectively creating a restricted
resource (similar to 32b low/high mem situation). You can (ab)use CMA
ranges for movable allocations as an optimization but at the end of the
day those need to be migrateable away to preserve the original intention
for the CMA.

On Thu 03-12-26 17:58:37, tarunsahu@google.com wrote:
> 3. Reclaim (shrink_folio_list() / kswapd / direct reclaim) has no path
>    to migrate ordinary movable pages from non-CMA ZONE_NORMAL into free
>    CMA pageblocks when non-CMA is exhausted. Without swap (or before
>    swap-out makes progress), the zone is declared all_unreclaimable and
>    the OOM killer fires despite large free_cma.

So what happens when you have your real CMA user to request the reserved
CMA and it is occupied by movable allocation that simply cannot be moved
because there is no target to move it.

In other words isn't this just moving the problem around?
-- 
Michal Hocko
SUSE Labs

