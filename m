Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30FDA606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oV7M2ylC
Received: by kanga.kvack.org (Postfix)
	id CDEF26B05B1; Sat, 28 Nov 2026 13:22:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB62D6B05B2; Sat, 28 Nov 2026 13:22:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BA5096B05B3; Sat, 28 Nov 2026 13:22:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 410086B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:22:54 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BCCB080761
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:22:53 +0000 (UTC)
X-FDA: 85485349026.12.52DA3AB
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	by imf11.hostedemail.com (Postfix) with ESMTP id C76D040006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:22:51 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=oV7M2ylC;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890172;
	b=TNGwupwoRC37MmwZTE6tpIaBP0dUCiHZiSsHBRKdn3w+lAazqhjL2n4LfEPylSig0jdjxk
	Jeoa19x9Q9uAKh1WQWvinG7A8WOdp5uQy17gB2MtD+O8iozlAp0vyEp2AfaP1n2jiK0y+K
	KQGZ0WW8e8Sb0W3JBfXUEGVI5WPpABE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
	b=O89t5R21sGD+V6HguqqBdr5BF3V5uRFZaU1meSN1XBpCoq/GbrrWuSUry0edJkHMThzS/i
	wW+hiM8YyUsxiqeP6PJDeJ400QK9GVcwAuZIiCSemoqUl5SpH8RqevOr86xM7Da+RjU1ps
	MFFpH5B8slFQK1M0wAyNIj+sH1UXzxw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=oV7M2ylC;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67dabd38cdfso9159973d50.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890171; x=1796494971; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
        b=oV7M2ylCyu8tPC0o3hci/IkIrIM/gWXYgTelaRKVgXeKpwPSCKzIo33ImhZifqpn3b
         8g1fNQzD32apxyKCnm8RBHDYnfZQK9GHyyzY4tNF0/VXkPHaYKioBMlA2jkAgqABM0e9
         wLEWkiLeJSCTVCZzAoe2+w6L5v2YR5UdtcpqQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890171; x=1796494971;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GewxSseQFxX2ua2oMn+xv7RIH0WTAoO3BcD1a5gffko=;
        b=BNzEWdD7zO2RdpaaXfKUVhmh8m538hYE6JUWrzGDsHcEir8/zlpf3+x/hdeQCmMgqs
         b/ijNSM+j0aTRErD732JP0N1FCm/kQcVWHn71Emvr9FtBw6QlgqJ7UUA+x24DUZEytRc
         7ej2f+1syNMgmCQHJSZIPm8IBiF86bzAyGeywDZT4vxkoIzHFMricaEe4a1pqPfERwJ+
         /WdJ4ZJtxvLgsneli71mJd4Bxthtya6zQlYr42pIlFFszFceSYaRTsY7r/kSQRqVhue6
         Lfc1VlVckQ0ZLzuN+56DiCBcxj5wyX7kYPPu+4CaoGDvHXb/NNsIyeIOEGWW6jIyTgNF
         bj/g==
X-Forwarded-Encrypted: i=1; AL+hErGbj5c44Dh7okLtPMWqHkC4zOAqTYqCL8wm7Z6vKzNGrP2jWjUicDaVB7UB7vZP5RVbBQZNjt0kVw==@kvack.org
X-Gm-Message-State: APuU4Z9JwPDsDvuwk4MiQtR/cxuz8V0wBThR50//VZHSyyczfhhxrBZb
	dAipv6gQ8HaQEKGcv48L/c12TONpujtRaGsJvAiyz9KukCjhG2uQORjJo/z4gv41bwg=
X-Gm-Gg: AZFdTZeEUGZYQnycEY1ndLWKj2Ca3IVKj8VmxOLHMq4D4KwAMukPu3wbtvYiC/pxTQ5
	9in4IwygVpEUP6W9jehlJdV4KdQPExyKgc4t7nMrJK9kMuNnyki/ETIukUdPKHtRd1xvX9p92Hq
	3i8M2QGDXMmuDk0uB5+oS66GSiZn5VoKWXCcvFT55Cn3kbZiHSe0RdBVxEmCVcfyVpZ0bIQPdOy
	NtphFyhuSSKGw7fdmEJJUzTXEYNdckkCOqGl8MhiiZQ6Qs4UEaK2KWHVGX/9dvIk8MBrdU0JOHt
	6g6Pa8kfxM996LTRmhagWYFSo4nhhVDUQscKX86fHtF1geEpiYWjWJQ8RGA/VbcHnEgJwI/Ya2Q
	mc7++PT6xR5+cvMEc4JwZDL3hr2qIlED6ewt0vVtIDZS4Pxbc0+o+pjXiOhI1L7OatJGEdKjwQ3
	93/MuPBJCn1Tvj9/qfOVGfF526vQq1Aq0FK41oL2R1JdKPzJTozkqsfspE15T9z97DNyO0bIwus
	kBHqH0na6fgn3FNG3WOFDdq3RhXNoUSgXY19Px+6c1GA0UH9sH9e5uAFJfIMe5Z5CaXt9GRkEvy
	sWWd6ylRnvHJtvf5OwAf2OFY/n42ZhmUzH+KHO6RoPEscv31VBF1Ro/Bb1o3YxrgPuNSDytpZ60
	KOUIaMqWdW9Kz0SIGwnO/C93jeHuB8EdKgthyz3FNKzkPQvwWyQ2jWf92+Li0z9fSPSOi4sxURY
	P8BPZirOIsel0X8/I4Yx72YAUoUGM0TQS1bkIW2VunFEorLYqGMrFGxctbyoDPXb1iIj+YFq33O
	E3EdBCIBCyzGmshbQtGAMI=
X-Received: by 2002:a05:690e:d5b:b0:67d:be3c:959b with SMTP id 956f58d0204a3-67df44405b4mr9993593d50.70.1795890170939;
        Sat, 28 Nov 2026 10:22:50 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13017612d50.18.2026.11.28.10.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:22:49 -0800 (PST)
Date: Sat, 28 Nov 2026 10:22:48 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] kfence: Allow selecting static keys mode at boot
In-Reply-To: <CANpmjNNwaeFmVxfPsvdVSc33_DoF_Gcz9DpjGWf6PLD_GZwAyw@mail.gmail.com>
References: <auA7FdubFEDVPB7v@chrisdown.name>
	<CANpmjNMunLgXHRqXgW3LnniCX50CLbLYsE3DpY7h=cuvu2vSkA@mail.gmail.com>
	<20261114150201.d428c3847d573be1@chrisdown.name>
	<CANpmjNNwaeFmVxfPsvdVSc33_DoF_Gcz9DpjGWf6PLD_GZwAyw@mail.gmail.com>
Message-ID: <awsb-F0cUJ5fIP2V@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Stat-Signature: 1nksa41nnnhdcr1si5ro3a8bsyzwjhzg
X-Rspamd-Queue-Id: C76D040006
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795890171-532539
X-HE-Meta: U2FsdGVkX19inHj985wdXHu5a9qX5/hBXls5m5MwIb8C+B59TeQ/NMRLJYEpAIr+kHQGy8njmhxHS/A2nxYPvljFe4mD/cCuZkiPnK2PVXWicPm2SaZm3KuPX55e57BOUplUqphzu0pzB21TMdIQHQTz6izXgJt1+Fyd5UktRytLv4IH5bjnS7eXNDZwQ14zS9lLaj8LklkrQugtRdQYh+/z/WKJWQ8n5DJYcUrhFFc8n/04fO8O4RpvQWp7SiqQ5ME89myMJSg8C/aibJ/yyMW8XmTc5OKNL7CznAlFTDwpukKXR6ptEB5N42DozPVVqIRVLT+/WYcaghxiUChCwHjWYoo07Rj3cDmeh1KyqKLyZE+2uOYDLpLuTMmI1t1lH2nWQW+hnCMq5WcYkJn0TIllp/XPnFNvB4Q0XRDaidp4513zkUvZMM87KLBXxKNAdybPteXl4mGP99LoF6XEtH3OrXe8LGSQSdR1/GhY7W4991tS3lGDnWp/Cu8/32ZadGdoWZG1aFNTQ/W+467G8oNPfO38U4YQvIRRlQW7durr6X7q2jwXuTa5RWaagN4He4N5BMlVVoy/w5D6xyqwEo58hVw/WE1r+C18ZZ3Heau0r6FmzuCBkJE9TfaDGg8XKer3oq5lJwJePAuX0kbzqbXiwtC3+C8vU9QOBEuUbHBfWhzqTLoe01AoK7lAz6ss5aAYvIr9ZfaAul8TF83GmgdjLQqSyK/D2ofYI73V+f0mw0u2KeyuibRucISGXD1CCNjpTDAnE5h8bnIl+rgQGAXXrmqHhlXd1Hv50lZ+UW3DsIn6Q6+B/RtpjGxWlR7Wkd1rEBTikfdTAnzeKTjzN8xN0BkDX3xhzXgKuOwsaz7f5OJ7vMrNoi/2kJPu86Bs7+H7o0q4f0pKhgchCPh88u9Z9SDNrVv3gZ0bK7Qkkc40ntvEaeuJ+QKsZFa0dfqlZv5LUfqMVVh9GIJiWp2
 /riuch+8
 /fN4QMZko9JQHXK106hiDElPY2nUalgzAAPbcuWpUJ1zmURYLGGRcXbnPcavjx+N1rRzeNSubBdI8lEi9DBG/vOe+oo9AQ9rr5S67aDCJWCf+DY+0SRaID5wXVslZOBPE3ejzCD3tWQhKU2SNu/p0rHzze8k4jm37Sssi7/kpGEfy4zSzlcwMLb6pZCu0XOlW6u4Ez9auRIXB/Fiuz3klQDxu6xPQG0urbUOWDbaHSc6Zrv59JcHYUQg/nL21XWGn9FipnR0iKZcG0lBfnrW6cWbkARZlnSxW2YmkTAUf3LIw8IoKe+l5a5Q4yhcpYYofmspGHkucp+Qg3XNP1o29aCpI25JcyIzg9QjmeVAwGivJRkGmawSdJ50r/oa6sQxjf5LrHjUYCRqc3GzE7/+dWB+tb7JADmByW66tu1ayFU/QK9YGGfJSbwnY030wWtX0DzfNN/+wexzlp3Me/vzCGne7axYb/GjaOoMBAJjOFqCX9L1xOPgQ2UOyYto0DVsxrbDYsJtbUtmOl4EPRXXiQXxMhxfbU1DBfyXczJvgi2ptzFbqUx4U8vmElXP3gDg1Y9seRm6XusOCR1VKU+xpBIWtNi57cyMcYCusD0uVV31ssY8w7KJlhlCv18cskx+WpNRV2VzET/Sdcoo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marco,

Marco Elver writes:
>While eventual deletion would be my preference, what you say here
>doesn't make sense. "One kernel across the fleet" does not necessitate
>deleting this Kconfig option from the upstream kernel. You control
>your .config, and the Kconfig option is default-off nor is anyone
>forced to enable it.

Sorry, I think I wasn't clear, I wasn't suggesting that we delete it
upstream :-) My point was that we want one kernel across the fleet, and
turning the option off in our own config gets us there.

>An intermediate step would be to e.g. not make
>CONFIG_KFENCE_STATIC_KEYS selectable on certain architectures where we
>are sure it causes more problems (global IPIs on systems with 100s of
>CPUs) than performance improvements. We could do that for x86, and I'd
>Ack that right away.

Sounds good to me. I'll send a v2 which does that for x86 and leaves the
other architectures alone.

Thanks!

Chris

