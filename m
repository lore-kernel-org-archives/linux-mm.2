Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62D93606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ieOdd34a
Received: by kanga.kvack.org (Postfix)
	id 992206B0961; Thu, 10 Dec 2026 15:40:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9693C6B0963; Thu, 10 Dec 2026 15:40:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87F3B6B0964; Thu, 10 Dec 2026 15:40:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 66A086B0961
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:40:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EEF671602CD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:40:42 +0000 (UTC)
X-FDA: 85529241924.28.DEE6789
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1BD5520005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:40:40 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ieOdd34a;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.176 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796935241;
	b=GHlhtg6RR3wwT6v+zcK1vDu48FWGOwOOxslyiV//qY96+aVacHlMxQVGZUXxgUzr6wgRdx
	3GN3PK5x8UxSQ5kicJLQoH0m1f2rgOgBy5nk0Q60ZEl9O02ao+TlghCI/Cs+iv3u8Fb3t2
	VUYQafOenx46T8GhdVyFFT73ugCDuME=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796935241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
	b=LUMvBn+ImzR6NoCSppbGUamUzWbfIznUg1+hYT70I4fMggkZNIKPaMG2sUKDrB8HuXFdU1
	quU+7jW7JN2J0ngrQdzRdFaYZYTZfUluZkUqLNdEq6VUcmDxc5+NeezTbRX1aOmlv1xSih
	+MfFS6pWMjCBhqvRIEWgwD93AIZGRQs=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ieOdd34a;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.176 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4fb5d96b3so2626007b3.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796935240; x=1797540040; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
        b=ieOdd34ayjV1trY+LriCmUlI4MsggQdRpwZdLGRfCs2DD+2fWQ4eT5CTnwPMvtUu7M
         lM6IL+8URDXIbYb8XkK9jkGQ+/eHOhlk6or1bAygJHwpjBa9i1gvpNGbwvshwoXrjM5Z
         xmI2+rvptFxZtNaM5+fOlKdpczDbwidAG55cI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935240; x=1797540040;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PBUpB+LlqTdMGt968bH6O0EwoFO4VfBa+9Nh9nD+dQ=;
        b=p20NvyoF+ApqZ0/iTKI1N4rcyCNKqTc0+2UOdVMNlY8MWHGFgM1vS0QRJIeOcfqr+M
         AbcWp4AXi/PNo3oyk121abIsR5Xoy99bA+4gCL7L85s7maoW1Mf/0GEwsOE7UOsA0a5r
         IkoP2OcDbeTE5KWN/rb0j1XiB+oK7Aoffj+Djd/zRJdk7VbzQYVkG6cM4QCH1UwcXZdg
         B4pr3Xs4n+T37h8iomA6yd30xwyhfJKhXTVXbXnilM9if0CQclMiToT5ADIQLObXA4ER
         R2iBmLKnec1KRu4azb/CQrVzo80S/4rXEpHU5lWLFoKPYn9qDKnYHa5ChAUVYPdDoSxT
         I5Vw==
X-Forwarded-Encrypted: i=1; AL+hErEqgs5NgmHUaR2DVb8+qV97/fScYgboTqc+5XR2VUxeqUIcx8It7GHRfXTg3L7qX5uG9ZdW+/8vvg==@kvack.org
X-Gm-Message-State: APuU4Z9dSzCd/GB5f+TPLMDKXxSKVqkp36UVYyW/+odbMNHRjbuxHpxo
	gHHLYLOMksNY1MUWc+pLrnRYHZPEgo9nibbUL7jKC/sOCyUpURq9Kmv4HCr917R66f8=
X-Gm-Gg: AZFdTZf4pYmPNwp8+NT4cky4lePjntsiBr6DZwM8b0iWLC6r4h4MKRWv9JQjg4EcFVD
	pJe5moqjL2NUL43vrxo+ql0iB1oESKVIhXMcTxwgygd/fzgsGb1RWhxqxaDjHzWhuCF+Rb4WvZR
	F6VFe0TXmhmoNfXJ/I6msIls/g0t/JYw5AAA7xxT9AsmRZQ8TdU21FsqW8wW2u2+Nn5pwkNodbb
	bwjdws3FJ2BGRE6IeDHOxMpjnJLZeOy/ZvWgtzHEesygr/R1qizqsj4phcOaaB24TVc5mkLwnst
	lJvai2PaZQ6EoTTA9IbN3yVOpHcCt4zE8RpwzSKGqINg87jz1XX49ydbTG7M3CXeCQA/j5GGeBa
	nM+stmL+sV+WWIZDWINBU+5mL4ZCKlwqtBcNYTHpjmV6TLgUyX6fg+KO7kt4TGIwPXEJlzD9Q8m
	nHJO33BenrGacX60cfUZC/j1VnIuZUCiDsg7uztbGzWgYpqd4M/hI89X/jJ+ckZD48ArQWngRyh
	BF5x+PHh8P6PETTJeWZ4v4aB/WT2XisyCV0Drt6iEbtUopgZn0drmwujyQ+xg6n07lbxEmMXXUd
	Xcmv00g4bjHkZ/dSPTYW7/9ig/06g6/UWtaSLsPjjtoVqC7vT8cdOVUjX7e4WsVPjDDePqp4/lq
	HV9U4ZtyMDBVJi4ZN2cxQ1cS5kljRu7B4/nNtNYwL7IsXEDucjumE0UzRHTokbcOUOM7OIMOXyB
	EyuYrx/dsWLUDCoCwm4qdhDpQxz3eLCD43x+FrarG5smAgrfVvqMcULIyk+dz0NRXDqwBphaOGz
	YMb2QUOlkF6FQanzw8=
X-Received: by 2002:a05:690c:9986:b0:8b0:c8be:f884 with SMTP id 00721157ae682-8b75fd38143mr218087b3.1.1796935240183;
        Thu, 10 Dec 2026 12:40:40 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea5ff50sm1141507b3.4.2026.12.10.12.40.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:40:39 -0800 (PST)
Date: Thu, 10 Dec 2026 15:40:38 -0500
From: Chris Down <chris@chrisdown.name>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Tejun Heo <tj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>,
 Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Suren Baghdasaryan <surenb@google.com>,
 "T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>,
 Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/8] cgroup: don't hold cgroup_mutex for cgroup.kill
 and cgroup.freeze
In-Reply-To: <20261209165525.3433580-1-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
Message-ID: <axsORlbPDkhOIeNV@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: sniz3877c138mnxunfhuwgsm91artii3
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1BD5520005
X-Rspamd-Server: rspam07
X-HE-Tag: 1796935240-543035
X-HE-Meta: U2FsdGVkX1/IIfop8SFXq/npdTq/X7CyAdwqUzn1kMNKKY7t/DYl79KC7nQBDhGhCuh8d5jAVtt9HnBHnQaN0zUXkbIZOPoXdlxwgS3WMOUoCMV2NMi9Alb3d0OjUuaFPvjweJkF/4s8GF7zQCpxG45HTooauqqhNstNlu64wch8XEnb9T869/9D15KTfmVxgZzznGyhZoWjSqg/UU9r0Xvx3iWl6IAnnxL1jvumq5/pQS2QzJSGxI0ymBxym4+RIhPJGxie9cdkftfZezWvcHKim8Om8SnyvS4N/UctCXCvh+G18+9ASt2h972+iLpxAo6ZDQzBFNpgLsnaE6/FntZEVgZsLoklRuOZXBQfRGbsB05PmH0oj95UADJeebIn09LbyDY/zyi0b+lbNUc5eO0XmafxDpdy5Nsoi+GabJbK+Je94kcqk+bWnzTlkM55qFRf939WUVgX2zAJ4jRwzlTd7nWp9OF+FrfvzalAr/B6wIDP+pnYIEyP7enofho8Yi5VJMEGt1nXFsK8xg2TMKWWy/p40254cPzR3nYuCC/iT7cmB8cyZurLnTW0MqrsWUA4oCYAS9GD6R17y4yFBPibcuO5JSafjIkMIBrflcEMDmqAzdReamSNPlze1MnOeMKdEaj9pTYOH7aGrJjUleQjkQQHvuXo8E8gEJsFpNjfSkR8VqVZE2k6bva4D8zl94uPnN9sWx1WtVTc0aZJnuMF4gfbLkni2OhLwk4jN6yKHIkAwfFKwvd9fd2h9OPx0PBBoht2UaqQvl05H86ym1oggHYcRvdiGQ57HLcbJ0bHFNk/6Pu2mISAPGtbPG/Tv/2lIDaaEwZaulhlWOKseM1IsttcMUewvCcB2tg5RfgsUW+FaJTnZlS0k3aj4mxCS/KRsLEIQVQ2txOX+7dtMx0+EKBy/jgxnCkggixG2iCo9P5p5otqt14yJRgLWBDB9rJpCGOHWYU4zyu+bBn
 KpVHHQ5z
 D+ijVSGF7U+kSBJNL8zDcwNElNPJnBpTFPQJtzCBwUlbEV8UVR4WaafIqLtoF6q59bGhmu1dIr+IxgQNQvXEfBqzx8s9DJEMtH5bKbQ7heLtw0zVBxEburaD+GgwaAVK5pFr+L7WrptVa1g2s8O9272fDjHr2cw2NxiPmlK5OHOKbrP4RaLahbT8geZ8wnSycbmPOQoc14fEe91hc/EYg0/CVKO5MtiMgsReEUepcc+v/uq2djbcrhGmY5LiGaqYuUeLXYZpTIYUWgTHyt16nZIzZAVH8TRxHyqJ8J/CESf1PZVw7X9XV0MgQ/JFr7SvEN98GJ9LRwpBpNYlHSiggty4IosfwL9v1JRKlFULToxkMbNar2bRyERxJG0OiET+ItkBK8vUEpR0RiH/LcuGkb/DlOhwcbWvGyRrXCZTMip3yWvA+OK97HXZmumfsvhCRX9rwrsQfnjYX7Lv2I3uIWS5zGfiqpzK2KpEPDJvzV5Hp0bLIZrYOCv2iRwXvxGTYbqheBhLuKO+TR3yX5fTQLJLoWQAH/ly6MAzc5QnYejPl2ZIkcMc1pAFv0XwHKBITyJ2yhWDrwHcTwZBmu60+RzuX6p5w84wWOwtWcnVogtn7wOpbSKhC5q7N2t6MKHXDGJVCGyAS87jqXJVTr3KK+OupcGdmTpqAqIhC1lp3P1rdsZGeBOZ1CJt++uYVlXYsUUViZkfTC/eN5PGzy1ohLaN9yi9hhKD6h1CAp2cUFsmStq1HLihBrif4ZFnCilw/By88kbC0burbr7uVsg6juUlOOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shakeel,

Thanks, this looks good. I've reproduced the issue and stress tested it
under various sanitisers and things seem quite nice.

For the series, with the kernel-doc warning from patch 6 fixed:

Reviewed-by: Chris Down <chris@chrisdown.name>

And for patches 2-8:

Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris

