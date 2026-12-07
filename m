Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F960606A687
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=c+SZKobB
Received: by kanga.kvack.org (Postfix)
	id 8BACE6B05BE; Mon,  7 Dec 2026 12:52:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86B066B05BF; Mon,  7 Dec 2026 12:52:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75A166B05C0; Mon,  7 Dec 2026 12:52:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 551676B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:52:52 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DC5581C4542
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:52:51 +0000 (UTC)
X-FDA: 85517932542.04.E267280
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf30.hostedemail.com (Postfix) with ESMTP id ECA9880010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:52:49 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=c+SZKobB;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796665970;
	b=zYd1ZLayjcaJoKewE1ZFWNlLqKMxC/ai4EvhkQkMBA/jArFaEBCsgv0PM56oSIm/cXqehw
	pnedZIvsPkL8rentVRsqZHOK/1xlRHy3yFm60z36Hane6zhUXO1Vf8wkQZ+IO/XTmpWeFw
	Wr8WTbetVTSV9KsXhQwy9G8LL70NP/A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796665970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
	b=2j7Dv3WH+XPhb1/3EAfFkB63pM0zKr2h8y+B9tzni5djI0GZo3HsCVczSdo/+5INQpz0Cg
	op0+YV3/t1eZnlEqs5wKyJmFt1lYyEhhCIkqFRTcNQkgPDH6gV7ZCToNJmZU78orLpN6mj
	J1j/MSiYkRaY51aSEAx+dPQDk3D/aLI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=c+SZKobB;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.182 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5364d86f7f0so46045401cf.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796665969; x=1797270769; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=c+SZKobBIYz5cWOqGmv+OB3srzFsXw1C/xDp5BQmw9nSbYklZvrtGcelQ/Ajbme2A7
         IIFOtuAInyEHPEAa7JNloiM/YHtGwL/7u5kqLZLGmBXcDeTulMlcXPbcklemlf4bAwoP
         5pAiWrwYKZyOKmgsg5bf3d5cZGfdJtExAgNyAkyiXBJuAxXtHsO5vfBmINBDQiQYBCnH
         WiVPeeGJJfLNzMoxn/WwsC10Qq8dme8GUC99lfLtsmU08mS12ZHCxUD4wPgkbe3wYg8J
         fZBsfGHN3B68rPDBNIg5YqGg9bfG9kwPrJ5+D/v9ySnh06YZRE7gtrYfs36/ttJYgOzx
         MNGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665969; x=1797270769;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9rU5jqV3C6woXgiNrXVyggmDFsmD5CA6cg5y+junJY=;
        b=q3BR4NgjN0Evq0qrPpCQrnPbB/9o0cTdtHNrVwSZgzh2u+/Po9CDRjdnaTeGP6SmMY
         bE2LyJSQ6KsqbCspHUIxoWPmELCWUbLKwR+6tqcXGeGMueEpAHgueDi0ClPQjgXiTF9b
         lJMqBzbgp2nDa3QCl3pkUUsf/l2MS8XBhZf1Q9C5GUlGG37uChih45LzyR/GlCaO2xG1
         s1oyEKBml0S6EZc+FNA4I/3Hbom4RFjhX20Lkj5Y05AkjxF/Ahear07+4qzwhQQ4AG68
         EarqAO5Vf5UzKyIIsutifr7Iy0krGUtPmK8IGq3dmBPVi5KilbDZ+nzP7Rp07i5+LGkT
         Ol6w==
X-Forwarded-Encrypted: i=1; AL+hErGulJoIaP+cpruHdopvYNJamHiew4kzWTlm7EHcGikJkoWxPsNmnCQketsQgzQiOjIGDTh7rBgCEA==@kvack.org
X-Gm-Message-State: APuU4Z+cwRYYps7NY1GTk+teK/O4nxPEqRNoYv2gSylkqrLcjp+O0hQx
	P8mFCaphW5o3UiubvGBlv5E5AXSUORrRm++Sntl8M55qaTBv30pqrJo7cCH1g1RmgcI=
X-Gm-Gg: AZFdTZeOOinjksKKsfLz+HjPks/OeryygRBsPzDS6fvpJy69YVWA1AiH/x3F9OhEX9S
	L91EtNR8oWsgHCxGQBV0h1i/OB6k8Bgp7W6wt4l5APEPEaiCaeuGgML6b7bbUHKENEyYlmHJxyU
	rDJMmeNRB578uKgEcXUnswhkDmB95NH3gYbIbragnStxefIQO28JkXivmARh9GnSB7RluIOumOA
	+FBfbyKURVkpj42U2Qf/YKmU1xIp9yc5SccWlsTNJvqXDglwaR6HtL2bKf5bAdByq8VddhvndVn
	7vIuPAj88xuozYZ9f9VHLm/6VyJ5dGZTDWIXpI+76RZWvt0KW7ySPnKkGkwIy9Df+FtPwi6KN3G
	FArcCycQBJuC484eZa71YMH/2xn8cS9dDd09/eF8x0+1ibzBHelbRGqBCvmDLaNMzywSz1FVnMJ
	ApNh+ogahjx/mBzuNkzG37WFOeZWE0471DPpl0V5OVYoVED4XO6cR3ZXH2S9mrPCiKkz+5wJG10
	pjTsh+09/f3rqj6JwGlUw2ZZWNz7xWzCVXc4xx4TxRAU+t7d/kLIjAcoBF7lurggFQaAFtE8Xsy
	m/oPSjIQ0qP6i4ji0I0f1kmyo5TksIJ4I95y4VK8eM3tO0+Xh69uJis1IgoYX8fg1GuqNU3u2Ua
	Q/xvKcWI=
X-Received: by 2002:a05:622a:4d3:b0:535:a5f7:d586 with SMTP id d75a77b69052e-55e38d7d996mr152829651cf.64.1796665968307;
        Mon, 07 Dec 2026 09:52:48 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a93b2sm93587736d6.38.2026.12.07.09.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 05/11] mm: switch to runtime nodemask length
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-6-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-6-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 12:52:46 -0500
Message-Id: <179666596673.2841792.5088745516095122436.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: f9ytj77rzr11xutgo5rionsinmma94ct
X-Rspam-User:
X-Rspamd-Queue-Id: ECA9880010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796665969-430912
X-HE-Meta: U2FsdGVkX1/5lQOjd12iw7UjyINUovuL0WtKxbY4qxySyYJR0s9WGyB2kjGxUlIsKs37SVk/JCcpxMUsZwHDxQvUhnZkB066+8j6o0t/ArROHaZiEO83kHX0e/moF1Or8iNfNpIR9g8dvnzIJPTgcTTirdc4Gq5HoCcLn0tUdA+FoAE2wx4L7bZ0FGkG1hLGgIdJADX5bOcnuEbta6SuEabthBjjJh4llqOA0BVwPTBD5qQAsna0JDYJxS8LsCEsPnrJF8uCgCfMYQt8PM2qVPP2zzfcO+EDMYXPOAhOjj29oMR67iyP5VPqwWZ2/UGhIkUGSQnY3lkQC2Gu5vxghsTlQz83oKLHcTljU32Qdc5GOwEC/3AXk8fSlHRs9oCAVvMIxCg7jL+C55rHM4xz3lmuLOKIo8EOV4NjCLQy5ErY4tvuFx4aGYFLrsxAg1GDbWfTzi3aVlusnxxG9DJoN+GUfj/CSacqqwK/Ornr+zOrz0ljwu84WsMeS7foUKJVG5ZxLbTKXKxIrAEWNi79rfDTuA273XODGhsLktst+gDySho58gAU+Ky3JYd8as5J0Loovz/wlRM1cqCoF0rAs8bAl3udAFroxspgT++eL/ucFzuVYtPn7OPK2QpCUTmWaXrUCcvpUSEXtLQWlLcjbM1GeLM4aRqf6Ce3ea+h2zt6t+cJTyZ6E19Y785AkDk6FrhyXZFSEcBmLZxKSsQQb13yxGjzFrSugoA1b+znlWDA4AjY1kiC67bJBX78qlrXqwh19ogGv4hufW4JTb6aqE4BURshJF3X24IT5E+ExkATlLfFlHrxYKOyAxOzBbSsRWvoH5EslERya6QXZF4LZdB9sur0i91QXtT3y+FNJth+b6uToaW4vX4xeuOonnjIghNXwQnwd+M7UmEnFWCUCWxlTi38Hadk3t80HJ/l54738crLhYiPFOQRkyt1nt1BabN5TddVER0LCy2HZ19
 HTVyOy0S
 wW0GsRux8w4r9f8ihZ2UmRgQwgw4+byHT3mpGgiRMxg7a3i5ASZWs9fbsB41FHpvS+xjZDcbcGZWKs9YML9uVkD1MDo9hdAKz2QtuMsc5csNpLDgCnYYtV5dg1zkk39+ZYaWTWiZcFbXLVxabdB/sELLfPzWnlw/ZsmYG1WSXYl4qeWYwpllgBoQ1aUk9beBVQKyG9SCWDdTpCxraOs/yrgZnPQV/pGHLYudRZfiiyQlSwsgM5FbMXRizKPZFfPZuwnUUbDelF/CxI2WwgJ06cwoTz3TsnaruUoZQ6J/RTQl8sORN0FUqWPJwYupDAL0J5pzYP75ZB9c9lDfXqJi0MgkI1p6VBfQzqcciaVSY5gV05ZdmanIduNv00x/RzA4KQwbj8L4lSsQ9eHY5F7LLMDZxby6i4/Q8pcZOJxink5as3sF9d7L2PhKXspcxzYNGmCBbsD7tfXKznyBFJ87MVN6OjKvFqG5jfkzvV+KOjuWeEbKHRoP0M3wwYmEow3HDGWDV3RKIJ62Zo+502OHF+3D1GFQ6iApMlm9gRtP0wldtjCuEZX1MYb+D7m/2c5pc90y5vtkfclvszheRjU6qnDfjz/TxOqurxOHzKtXxCj8I6ldWKoOWIV7+WmWpdi9MvfxnfPVFj6c1mT4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking conditions.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>

Acked-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
~Gregory


