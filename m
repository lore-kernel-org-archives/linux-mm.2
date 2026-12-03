Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2ADF0606A68A
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RVl5KsCF
Received: by kanga.kvack.org (Postfix)
	id 3F3556B05C1; Thu,  3 Dec 2026 08:57:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37D176B05C2; Thu,  3 Dec 2026 08:57:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 244686B05C3; Thu,  3 Dec 2026 08:57:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 05C466B05C1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:57:04 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A2B8AA81D6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:04 +0000 (UTC)
X-FDA: 85502823168.22.10BCFAF
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	by imf12.hostedemail.com (Postfix) with ESMTP id D7B084000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:57:02 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=RVl5KsCF;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf12.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796306223;
	b=vUlMfNJ0/bA7cHMON/iBI7l2Oa9K6dY+eIn/j8+lA7MrDMPSbcDSNw7HkiVxpZuMOTK6Xe
	j4TPkVLw8PDvZ+ifIVJd8lboW9IY796gPA9OeMkBbkExIKMAxUXvFXrN248wU+Zll7CRtH
	5XySB/7FJPxTBPPOYyPiRe1pLYj+1GI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796306223;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
	b=Z08QOosIx8fSkMh+pZ2rhg2EpxhPvdDyxfm1rZmq5pNudehuzkm6FHLMbulKI/P0n9Nop6
	HzyHixDOLp8kc3ehCAMiqDmsB/J7fIfWtoJzjCaU5pvjZhIOvCdwH6Ao3c7KWGLbYaG3uO
	GNe+/BFRoDUnmiSkRFenH72l8QUQLqo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=RVl5KsCF;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf12.hostedemail.com: domain of cuiyunhui@bytedance.com designates 209.85.210.178 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so417493b3a.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 05:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306222; x=1796911022; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=RVl5KsCF/94LOkuI0jflU+iNscElejc6qmBV54A7Y2S8hQ992ym0cLD9JFEYZimIUL
         EAWULL3Nsu+atWHnnotB+2yMrAMRgxi6ka+N1RrnUOsTzbG7cyowUWLszuLs6XrWtoo3
         Z5zNhdDlcAoTXkU5H9NXPN8PZsjEmFkX27Ix2E4RcEohSifwgrJrx2VOhLqBtUk655Qg
         o0ZhFlr5cmcmWBvs3njJE2CVQ1U8QmIlmLMy6jRHuhs8lDpe3ZulGewSm+GTuGQB/XM7
         xxFhQ9UbbeK1fn9HNEJZJPqguE+XQYQIjrflXd4b9PV65W/xw/LohqKILbw5U4w/4qna
         VsTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306222; x=1796911022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7TrwTzAeN/u9RLNNK9oYQ9zEPccuROwXjOwG8xqxFT0=;
        b=M3ywEA3QG1r2ofoLr+JFUtgYhLHkUH5rKrGmgR5EQsJpIesj7F/TM1E8E8HSToKhu9
         SGLIo7OkAa/ao38w3PTJergtNjBw5l9Ybk7/lkqI0lQ3mIRHatDMdpsCXkEjn489SF54
         Fbtcke+yzX1SdJa0s6TAQAqYV86AjnDaiGuNXcFmICzYRaumkny0vX1yT9ie11zfif7B
         jkzfYx0ph/WERfS7e4kYgvOlrT6BuDc9Dx2gwYC/4L9LIXUPa0x0nqw+qZURpFiuRTLU
         uuPT950iLX0l2qYqn6aEdgtHdM3/jGlWcotCzENkWBIRY2zdUH7enVx1wJ2hn2omKka3
         dVfQ==
X-Forwarded-Encrypted: i=1; AL+hErGl8J1RfwNJiu3rP7xOO/30pC+UwyRVqdp0QO7iIQGvcecjmca3XOVYSFgtyQpg/C4WblHuT8RQLw==@kvack.org
X-Gm-Message-State: APuU4Z/UgOtdC8I0luSQhOqiBvoyXP/8k5Pru/Isa/B5BcgKiSnIhoMl
	RP15Cn9VXgLuWLNMejNA6ePRpLMI7QDaq377a9qKeIJn8c6EWAqgTxy9hWFlRlYmYy0=
X-Gm-Gg: AZFdTZdq1Qs8A6Nbs3U/6YekaGff2jBqbnqIhEfMEZ3LMWLPnvOO8D6XpwP2Jh67TO2
	DS/ZUwXBkzkNCjTz3NJ2ard3tyeW96MNq55qVIlx+dg7xOUMTzVKcbxLqFdvihxhNn6zRRJl1Qs
	jDa0w8+QAy2Bd4LlQ30ZucisD1bGRnuqRwYhdrM74Utm4H5ZS9JpAcM2hOsm+qgSsE/q9ji3pu/
	Fjandq3unjhVJdhfCf1D1Z0ydRfAeZVTEhk4NchJqT6TAb+POsxh6EaTSHZ0h+3iR9TQT8liRsa
	JBdmRcwY6jKTOZQJ/vjl6be7KBrNV5N4hh59gToHY2HheFO4Ux74r0/ysiMsOPnySVkm6BQZfkr
	ep3/KjXWx5eq9Hj2h4/EJtmedqGbGyGwQqqCOigWA8nuUxsiruF8GY7pz1Sy08F3J/MLOQstEUO
	0PJA/9cul3uchVClfwemPej6zLWtDpg4mHvnBN7CUm/2o6vbVOc3Bmp/QNbdE41nH0I+HSeUKXs
	NNGoisNoJKQuMS4qh24Zn3ioTkwXPRtU+vAjujzQANUej0XYPSsOof3y7eYR0fcFRSLBRJYVfWp
	t8Tudbqewo53xp42sXCiuk52/V8z9ZUDI5AChlPKGEiBvmNoCBsWYFWYeEICs7EOhmMj
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id d2e1a72fcca58-8c87bfa766cmr43327675b3a.22.1796306221622;
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:57:01 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v11 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Thu,  3 Dec 2026 21:53:24 +0800
Message-Id: <20261203135328.32990-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: dcxsy9kfamjc6nz54e5frby3756enmmw
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: D7B084000B
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796306222-856662
X-HE-Meta: U2FsdGVkX1+0+KoCDcHRwrQZWo38Bi3AGGDrD2aXNnywA0zvr3zhaadcpAWD1t553yDxumryhXJjR8fC0pBb4JCdcqmuueI0qjcowio59aKIJyqxFVdC1GwO2h5UEMhOKXqLddjfa136L8pB1AYqnC3fBqIBQ2o5umlfRtsy+ntBSeUArZxZHdJHY3M3fRc2tPJGnYaqglPCTJUoEiFs80h5MtsIoEiIG+VZSc14JW318JHROwugK4FUzXBZLBLmDOBBStKCsKxHpdcgESB4KahWP/Lw8YnOonzz7j/9xBvFTm2Y4tgjWpPo7BJEGBEak5Eo0gIdaY8xU4c8HpcIZ+/CkdnmsmoAKEfTrb821bCOKUql08YvoGnqtShzXy6rGdME2uBHYQB1Nxyhec4RbXSGxarOmKQVl9WGAuerxkq9OmWYxUMT0ZZbk9reJFL+WZFzBjo87rw78Mzkol5S+nEcFDbArnxHH2c6APg4toTm0htQwvotpTcj95WTROrZAQdWH0tJNxfiDBSGe41T89Vsv7PAEi9fhoWEoUCKc+5ZTbZA6Hak+c3UL9kJQg2N23iM7jrVa8arxsdhm46726nmnI3VyoMXrWfQB5oc9XGDHbpIVAunevS/Eo1OWiWxSUf1G6vMlDyk9axUJE2ztRxc47uXv55NnogDss2JcT5jo17CUlosl+jB1D0km6jKqDwGLd6cjpjlBUaIoY2rD4qU1bGOqSynw6+2xjeTsHJ9rjnWKnun4Hdq06vVU0KWyk8c6eX3dKZGTJqk2XAaQ2motzt+fGd0dqsQPNUPMEIHvs83bRXp5dJd8WDVAmagOiBpBqVrqyVpj/ZFtvc6iDdSLKfA/SiBcNPDQNo3KbM32W9HnZ5aF9TcGmhSQp23rG5LWxOqdrWD7ljzgpywfvJhfDQKEeOAWFaw45tIWUcbdVdcbkoUigKbmZJfP3Oh5H3nsYfJGImAqNFsl9B
 lmrdyshE
 5R8zAA62KGEUnmrMA5RnfSbOPSF916F+s+hLeHpmtR2NiZRPCqo7EnyINgUqZcicYNNj+AwmtNINCIir3s7dO1nGHQ2q9+sZb6+CwNkIZwdzSCU/XREmVC6njYCaUmRL512RDBYzTMEDOuhkc4PyiHl/eLD2a9k6BsIUolPPS1qJkYpp4/lcr5ByhL2xAp5YbMHIoBMt8u/OtdK20FJA1CQg3A8eH0q90zKEK12nBt6ofScnGSHMMs2cQ7ODU6pxP0wYwS8+jTf3+1u0D3AXkVpxfUbUB8fr8ic2SXraXj0CB4w7TqcJ8q8ikjPvjOIKKGjhTOj8rb9MBjVS1OEDtFOd6wrDecnuvDmYiUmJ5csxPDMpxo2wq1770oMNtR8cN06XllnXFJ2StwEBqBzmHnxkwxabcZu0vMSSs01KFCCt8tTiR69KR/e56ZGCus8vXrYUo/h1XnvJFpP3qS+V5x97LGpsB9/gy4K2uSZSure9fzRDjEMulYGCR62oa/KerY9jmBQX/3fwjxwoHwDHtbHgWHW9OAgvt+AyWn6PMdl7/wqdhLTjHQUfMwlfYopW8FO9QDWuaxo0hRMvRhdqefzjXAxb7iQSR2O2cADCQyofBHfNED50rF+boHt+1eGIVsAYc8ooqiPsdOF9gp+si6grv61n94+6baT6OJ/RVZ0OqZ//lLpw+MhWqSVSMb9z4zaZ2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index e39210ddd5026..939a0fef7246c 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -279,6 +279,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE

