Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1970606A686
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 11:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrrYY+tP
Received: by kanga.kvack.org (Postfix)
	id 134E36B05B1; Mon, 14 Dec 2026 06:35:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10E836B05B2; Mon, 14 Dec 2026 06:35:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 022256B05B3; Mon, 14 Dec 2026 06:35:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CF4E06B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:35:56 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4FA4FA030F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:35:56 +0000 (UTC)
X-FDA: 85542384312.09.E4AF83C
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6FF9BC0018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:35:54 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PrrYY+tP;
	spf=pass (imf10.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797248154;
	b=WRkAIhANIsEjJ+EUs5V2+hvGZTbglX4APOMJAo98Sb3PINQBJnnL3n3+WmAeavDRSDpMly
	qLDKhb743DvsY5Ix5T3S/hZEJvCm75aLnXEohMWVycUdKUAo7NvunKnKUWyhGXvZHFh9Qz
	DF1YWF8S1CScd2DO8T1lsBjlLbE2O8k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797248154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
	b=Ev1s8SlWnxqHjKwtt+QHJVc7bO8CvrXORqtFuBQKrSL54O56bdWZkOBbsTli35qefuGwd2
	oFN8Nani//tw4tA3cMUWb/hRDPii8FkMgVTefyDi5J9b5llgOiNsiWT7LYESFBIxXqkFlj
	VjyPFgQRbr/nuLEXS6DS6x6y46kNKxg=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PrrYY+tP;
	spf=pass (imf10.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.160.169 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55f5a373d85so12708401cf.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248153; x=1797852953; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=PrrYY+tPB6tTSyaqDi2BZxzYx7yM3aqkMUtkEH/InO/PbmTqqMb/UR5Qzs4FskXaiW
         IlEy/Pe7WDudpWXjr7YS13AktIFC/X9bL+rMKj+rb5t1k6RSOKqKp3lfMmN77Tdd4TC/
         C4I408DhMK6GmqixwBrk8zovb3341G9MrwGUPnIAbmBGvW/mNjKicm/5PzP7jAv3hTzA
         NguGX/PkCEYy6LBol36LyMnSBUOtrfjAb/YrsTwGkHTAIFQbP7eaPAOEZJHobgudRzKG
         mQfhKc+Kl53TbjeikKaVOU1bpoQOHxV7IbNT9DRIWkp42d0yuAOpUUQcx0EbLYAjM5kl
         B6xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248153; x=1797852953;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=w72CkA0QVwdYLAU2oVIeQ9UsGlci1FJrgeb7TnB9IU4bfHsg8QU6ZwnnEyaTrMvLWI
         xUvXMrFrmq1zw02R1e1R2VEE4h8Kjhv1nXbUXwfTwLybXZjf3j0HRKZerTJ7n/AiPpcR
         /+oMKMKbmKlnGS2mueo2oWwNrFXlIMPPh2/eWsgd9UNfOTFFad7qMlqa91PRSYtCQtME
         BRSV+4h7zD7CBA5QlNgoXix+d/e/auwhhuObhn0AaDVlpiD8jHJP+VL4Myi5PvutlWIj
         X9sIquRqFMnK1Bayv34+BBBfiKjpv0rfeM1W/5W25Z/egH4cVL6RQU4uOu1Zj3fLrfZn
         Tbzg==
X-Forwarded-Encrypted: i=1; AL+hErHFjWNiATZ8Ll3uES6SztUemwWpWTAtKUXftmP5aKQXXN0YCQog+2atM68Mdk7520Iebc6rsuevBw==@kvack.org
X-Gm-Message-State: APuU4Z9sJ+W+OJdK/5KGQHtytISaFVifs+0dPz4JqAEe/g90GBO7Vo2/
	kFRh+Sit98RBJUAx8Yb20CX6cdiyDQUwqz49Q6vEPIJMeIne4CRKcHbk
X-Gm-Gg: AZFdTZe2fd/JkJ4h/gnbsJQwKZ+mN2JXex0NQRgn4ZWqvocVDH9yDDNVcyVB/VKXTSt
	FiFpwGfr/MjA9vf9S8uNl9fXO5eJ0iEYEN+DviM0pfRkSLniXQbO5UeILGHekud4u7oIxdGTr7z
	hL8jb1P7GeH/YCPsTyqOw1hOO9TDsLBa+TWaKaOcorutjoIcENiz+6kPlHIcKhMCk5mukUezhn1
	mvObDYbGwbF3NKtqbWSpR95hlhNEGjGfXLlRYy4t6cddU1wtnA98QHHnj/Tbi+IRLVrVsZNPNDz
	A8iRTkDg98SumrqPZFdzcBGksEo5KFWbPEjuPiISZ4Cp2QRc4FYq7v79GGwJ/GHwobuJk9F9rHA
	bwzE7CI9+qVnxeSshEzD3AZKzub85HAIS8I3KuNs4Rls6Xnp8RIZllOADyJI/vg76rxWeZQc//1
	wpYTpGAAtuPWIlEVgThRx/NZNEB1ghv8n9aSU/4JPuiIHoorMHhn2nfcdfkCiQVH7403DJ22zUG
	949exOc7pBgH7bZddalczyxkDQfaaMUZ3HFBvA3UngpWswbqiqkPi/zkZVD6YkRWmZ2txC5gFyI
	nbryBb03PVkQylmGbOeXKX1NVRCm2WmImgMX34bXQbtJmClSuLipyEUrCYXT
X-Received: by 2002:a05:622a:1923:b0:55b:b758:9c4b with SMTP id d75a77b69052e-55eab57442fmr96456541cf.13.1797248153483;
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:12::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bda661sm33947446d6.19.2026.12.14.03.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 03:35:52 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
Message-ID: <20261214113136.500509-2-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
X-Stat-Signature: bo9us5bs4dbpp61afmr99xqz7dfrb8jt
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6FF9BC0018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797248154-720179
X-HE-Meta: U2FsdGVkX18w48XiWy1njTaCzW7U2jymxS2JBygiiWjlx+E56OBTgbTWSOk4/MZ/BStT+KmpsDZzPNMIxDL6zNwKdX9vPZUGn9jCeYNesnHF9ehkd0C2rr535d9/869N9BGDkpbkjmUmXaqpo+AdiqhRLuCqxkBgf7WEgle2iCsfT8OBqYvVpWu0fY0PYhYztIdFRad/A6yKHWl/OgmpjBUsYppo5jn7gG2fuJKrNza9QzZwwjAjo9IrFMyk8WLSWi6+4wrOLMMmR3prKMD3KZLukjMi8YJzsQMAXmFSQmtsr1M/z4cablQjCymb4TMATyLDSvAoe4aJBVlMAiIT3soohWV8rz9QADdMlGbH/a58my883mi9rgak5wFqZTuIn5N62pg6OoK9U38ZQtgz3sKJwd8gG0oByDeu02eYecrllZG7FlxalgxyL/c2whBPNQ+tjxdGSwQGN7bxDyD4NxI61ailifbf6prtvF1ym+dp6WJ/N6QtlhEM0KwXil2bnfSHaX9juq1wmqabxVD226AdLOUWF64iPRXeSTA2kSdCS/PMbYEbhrY9LiJ94um7ejb8PT0ScuwjCtsZCKQhSJu8d+YQI6KRu0uDjeHIQ3Y5jJ/100F6RwS1p6bUuJn+AnPBwQs1QUtc683XcH1xosJXwsqoBr1VPzFpDQeCOcuW/1ZICGsGdwzR5HatGvS/rYTLw7TWmdcR1leGfRSYav2N6NhVoFq1ieknWNYrTpq6hBajp0yGpaf4yKpmsG0VvV+XV5QJ7WamMbTgbk0JfZ+ZcBjAavbRzTna4sN5tXjagIO32BlVud/5Dv7kHzyr/BCjSFJkGAOb1ypIU+D1ICvK9x9hZrUKMiH7zV4+h9QLseDOaLIBzuB90rxldTCNc6q1Iwq5zeGzJW3Mz1iY33cbExfoeSLYFxOlTJUcDbGt1mC9vUT49IJJkfCl+1rt9X+UG8vGi4g/ZF40DIZ
 Ge5Qzlb1
 smwy2IHyfKCYNxuAQQccAf058/HNyvB6ID/sf1Bqsn7L05CLYU3HpL3d77o6zZCClMxRM3HoZdLu4HB8MrBJREvRdLyWb4vT4xnuJIwFJl0qCau4GJCE75PwtaY+mbTe2zLGyRYXGo+8NqJdgw2r841gmDoVQ2Bt11jDqfCi5voGcYErHSz2anlYsh0FJRAxCRxg0F57Y/9Pc8Yf+LIUN8/HDMjnhuIn9EbIMg5X7P3xXTBTxDjewykVXdgTCup8lHgkS/+fh2AwrtcW8Grg2H94QmROWmqoGmfOHuNGh9s4FCrK/j+WziySHWBXazQ7ysD1SaH22uztZ23JRl383dcIPvQ0FJ6uisjw96lDfkQAmqjWtVJ4d5tPznectUVfaFTglEUDrG4CxEbt8WlRw7PX6c/lUsT77p/44mNQu3pSCNlkJQ2gM5DqUMVUEPeCieGsO9ImCt06fk6mbxr8aFQ5N96gGizNqTRQLUlzefOt37S0YxJP3U14zMxqnM95cwBOv1wauJOWMUH/OFSmXYwMxxYrWe+eXDtL1gJVpF5fAOhUP90fg01xjr89jsmEEmQ70UqV5KtcKeV8+BQToHcI5MPTLXUieKiy6fQI/HdY8lZZG5Qazsztxmvi6rdb/VbZhUZCBUnz9ufjTh5iiGPS4vguo0BFAaTbOPMIz+117xoGpX2wytoZQbwPbc7W0LbkKQJisuqAorg1rxyR6ZN0LpgNnEld9418OjZMoO7GGmw2qSj9cSPXIZvPNVUosQEmvHBsOVkhaZzsATvuY6727ZDhBK367tvXCpfPEZ0MyZH8swdKYnCVGVcWW2CEn+CfqCxTCmiYlToAztHeXsvyDGV9Xi7wNkgfbCOozkVsU2WZT5DAXwlQ3gRrInbsLdX26atYmVJnx5IEsC9qR2Nz140+3aG3btRxucUsyIHw3BjFUiKmwo0ebbUcKPIOqXmI6Bn6MwR31+B4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:38:37AM -0500, Gregory Price (Meta) wrote:
> set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
> padding beyond the requested size. On a 64-bit kernel, a compat call
> with a 1056-bit zero mask ending at a guard page returns EFAULT because
> it reads four bytes past the mask.

I the issue is actually even bigger than is presented, since the window
is not aligned properly I think this also means some nodes aren't
checked.

> Validate only the significant bits in the last word. Keep the backwards
> walk word-aligned so it also checks unsupported bits on small-node-limit
> configurations.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
> Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Looks good to me, have a great day Gregory!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Orthogonally get_nodes() was pretty dense to understand, a bunch of
bitwise operations that I didn't really understand :p (but maybe that's
just all bitwise operations)

