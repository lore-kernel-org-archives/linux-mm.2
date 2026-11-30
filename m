Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5A4A7606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HLsAWASH
Received: by kanga.kvack.org (Postfix)
	id 724146B05B5; Mon, 30 Nov 2026 11:32:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FC616B05B6; Mon, 30 Nov 2026 11:32:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 612366B05B7; Mon, 30 Nov 2026 11:32:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 41F306B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:32:12 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BFF70120B65
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:32:11 +0000 (UTC)
X-FDA: 85492327662.04.91DDEE0
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf22.hostedemail.com (Postfix) with ESMTP id A48AEC000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:32:09 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HLsAWASH;
	spf=pass (imf22.hostedemail.com: domain of 3CKUNawwKCOciQNWfNWURJWPPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--zhenwenliang.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3CKUNawwKCOciQNWfNWURJWPPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--zhenwenliang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796056329;
	b=1rlCrIw0y8YLOCViOfXrcN0ABx9V6uR8SdXBkOGhb2kP0YjtRnqDPY/GXuYUfR5vCrGtYh
	8i759ymm19grcMnJTTu2HadPrcPdxgzWnsQwR6apCkybHm9MPSMTWXckpFTAOoZu0pp94o
	7I7U8lKbBMd9x9i53rNds+8VNelPh/8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796056329;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vcEOkFyDPio+oA/MhRDBBUVAFGtEInUpjuFoqMN3C7U=;
	b=HRxFF+YWgEwogX/rRzGATJZcAVrJdPGK14bb80HeTHrYPmOzipKtUwxsGNfE3IzbDTSbBt
	7DBEnIVtgxeXM05uA4e4r5k2q4walinVg0Y/x4AHyZk41z3ZZBg1o9BfLuJIHOAxputo9h
	SJ3C6pZX37APocDtqUwoe7/WbTx24M8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=HLsAWASH;
	spf=pass (imf22.hostedemail.com: domain of 3CKUNawwKCOciQNWfNWURJWPPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--zhenwenliang.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3CKUNawwKCOciQNWfNWURJWPPXXPUN.LXVURWdg-VVTeJLT.XaP@flex--zhenwenliang.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71b689a4226so7685720eaf.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796056328; x=1796661128; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vcEOkFyDPio+oA/MhRDBBUVAFGtEInUpjuFoqMN3C7U=;
        b=HLsAWASH9sUvOeFKsz8ayV6kbWotu4rlTBcwOnyLmChVj1VnDKquSpnoO36K6q3A6l
         MWdOCTcaZgeTqjyDNZvfs4zygUjITUzcX0GmgBWCDIruOJNFz5fG6rQtg34IAHXUVbeU
         zi43lJ15eIUnLSUcbQ/L+vcjTHRd3JrbRj88rNqJje+CJ6FpIgZuMYGOAj1ibZZL6/5G
         mqf+UtvQV7WnUgVgMRGSn6s3Ik+I0x4rsTFOY/bzk2FDZR12+V6kuI7+8YDGkrG730kW
         Rbo+rrbZ22JnotMgFXup1cd9s/UaDWIaZeV2ympn4APcMpT1s6PsXVgtr7QZxwEnKbjV
         LNQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056328; x=1796661128;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vcEOkFyDPio+oA/MhRDBBUVAFGtEInUpjuFoqMN3C7U=;
        b=Q+o/0/ivkcborRAJ59f17RcBzC3DPhNW71MWOEaiG7qSn2WQgasbO78zSF5oOtz8Ag
         w92p7EGfSuaQKEKRIpXI4dM9IefY4jp5fOjh/PKK51Wf+i7avQRlvErArlgEDUqEfcZg
         zvXRU7BsVJCtLQ0UUCVDLd55XMBF43YAAyeyyIV80Cuc7bNBlMVJOrVsafLxcOpvzBP7
         pdUrZFmbdlnHxwcyjBhx3QFYpJQyocCc/nMzv5U0Zmy9mLY9Fw5gfNupwxz2rT+q0FPk
         Wf39ySdwEoKe/hKCnjxCXXNh1j859mnIM7/0xovS9x2SiJLADNwMEY8bk5NevCn3+kxV
         IovQ==
X-Forwarded-Encrypted: i=1; AL+hErHOPn+JYQouUHsEX+w/VdXYM2ZzXYy3MDAUJsUE/rIWbImngypF28J9lQxzivP7mrntQg7eGHqT/g==@kvack.org
X-Gm-Message-State: APuU4Z+kh+hmKanE40TcobzDqmR+bdbJQs0VBBJG8Doy9n2TFr7QE24s
	sd78+7C73c4+m+f2R8I09rp+I/YphsM6GtRhUSIAa8EVQtGaGLM7Xo40LJWTQVph0XcpETQPrGE
	xfdMolPhTR5A47zwZqlNvtYyGNCcXow==
X-Received: from jagd4-n2.prod.google.com ([2002:a05:6639:4:20b0:61c:bc1d:7f6c])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:ee98:0:b0:710:8db7:5f57 with SMTP id 006d021491bc7-71b3959e880mr27198035eaf.78.1796056328093;
 Mon, 30 Nov 2026 08:32:08 -0800 (PST)
Date: Mon, 30 Nov 2026 16:32:06 +0000
In-Reply-To: <aw2eTbXIkgot0Q14@gremlin>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130125301.211855-1-zhenwenliang@google.com> <aw2eTbXIkgot0Q14@gremlin>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130163206.944959-1-zhenwenliang@google.com>
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
From: Zhenwen Liang <zhenwenliang@google.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A48AEC000E
X-Stat-Signature: hfik79shhw1h7dmhunycayh8z7ufmc87
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796056329-747606
X-HE-Meta: U2FsdGVkX19Iep/WaicLMAJ2FGIRXT/h1iNakDltNp0nNm7h8JHyvVrGyl+JLnuJl21bpsCs5/E0GGlrlASALYy4Mr56w7LLt1PL4rHc+/V368VYnBoO7RzmSqUugOwvL/aqROu621nuuyCjCZYoK8p8hVEEgj5r+abpKxK+2+HWNmuqlrB4nZHGz2N9b2hSe2jnoCe/G2AxmxTfew33wGO7QpG6J7PlBwwtnmufOvv3o7aYbHPmR5+phixzH6An3AgkPnD/aIFAOJzLlSH9NXqWQsjCRz7kn9mnSOzyRZlZU37KXH2io8fswzE0hTxd6TmICC4+sKSxv09B8o/LnlUCYdbCqqNzCYYdDojhifRn9+3FxLiAzSSyIeh+6VHiQJxHwQrBv49dyWEU2ffKE4nWEYIxs2SUSF6tEjkOB63ZhAMMZPCc5kWhvD7viy/2A2TJy1UBKiAxgshkorsGj/whHgygVfSxBpzwn5qoEKijUHBPdUV2ogzQCdRfEKtmI6eOQ4M9g/BdBCTVFewKW6ZRDiKw5ep99ePmQ9EHXfzljFIOSPA1hhgTim/G/Q6x6lHEnX0dP8cglH73bgYBMe8FrnUMK9R6ki/B3k7n3dsaEV/1DCqcJIEozsK+AFV+B1kgsS7S4bBYRtP5dKHkBcWp4WAhLUv6RkcvPRZJNaqyGqqVvrRw+ExSrqmMgTLl96u+DhQPtizo3D4bmqru5Mp0U+yLo1eyMjylvYNRed5UVaN8+5GQN7adhHqqFnoShaxWwktWwJI9WuoaBMHOj5JfDNeUV+i4EM2pOC+SQB1eh/cEDzgwv3NcAoNGshW+Md5YaG+Y4plMPfJ4r5JpYlQldRwfN3ceCncu9TLd9gZFhA9/BHAQMb7oWWicUh5AIVQa6kFO37dvvmxaVxtq2+sJiKa4ll6lm647GYii3BO2Owcsl9nbylb7Qfu3GvqQj3jcXEJs6l95JU5Tu9p
 SaNlU3M2
 3TlaV26S1yjW6j+gygNmptAnNMGtvmcXh8wizo01IWlEYoZPK5vBu1MjW68OSvX0Y3aNw6jgbq34fQkkIspNjO6uFfCIp/qylsFKHC0R2yqVp4bHY+3AoZgp34uh6AFmudWQVM2DuN213P2JJJCYbNwcGYDt8TxiuyvIAIkJoBal/9C/hmuUkZFncmSsurbYkH4YAdh5/RarJPN4JaFswduB2+bhTlB88V8ik83MyrYwJijoGQLdoIM7Ti2btEzJ6E2VEhy5BT+zRmGvkfkH874QjXQiX8ecU1CrRWL0IHVNda79tKrkqwvl6TtkQF20ggV0cniYO2Z2suoCjmGwpZS1Riuw6+x84USkdJFF7FYK2KibfHL0xG5YX503J2/9ZWj38RGq9ebusPV2J2vWTp1B6wqZC16uMvYScEA1lAWNJ4+8L/PPfHMGnwmznOIwCTI1RqJyLCl4tICNLm9Sbsqhxz/3hANwvLW7OJEjKZLWNDygHE6pGH2pMBcGg2+A3HFvQhGZp+G6lkMUG7vnrPri5oN5f/G5CSHFkY/eNjMSpAYlonr41xpZ0VzIyAG4GuzQPQgkLpQMrD9Ob6ZDfFGD3lA5Z5qU1prwUlTuhUJHnOjEkxHW5EsDBMxYT0q9yDkBZrVXJezIwt3ekPtDjoSpiy1mDPXF/BGmbVMLLwypgbPLndzY5Bfd0tzPI/Yd8eWMApTrYMfAJNf5LqaF4FZHnASpA7vZYZ0h5CFIFfkR/UlglDqaBh1OKz79MfV4R5DCKqSLEU0/D+hgw+ReNneEyhf53AROp55/nZTTIWUfgZh2sBPcOTjBKAnev6ewEMwv8uvFMqmKLYp/XrsBIeIz3bNunR53pf6W3npVNThszaQateYjVCYlT1KP/pTwpvhc/frLb7UinN7g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

Sorry for wasting your time on v2. I sent v3 too soon after David's
reply, before you had a chance to comment, and I did not point to it
from the v2 thread. That was my mistake.

Thank you so much for reviewing it anyway. In future I will wait for the
discussion to settle before sending the next one.

Zhenwen

