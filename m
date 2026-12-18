Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 018EC606A685
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvWgxpCP
Received: by kanga.kvack.org (Postfix)
	id 6CA826B05DD; Fri, 18 Dec 2026 14:19:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 654156B05DF; Fri, 18 Dec 2026 14:19:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 50D626B05DE; Fri, 18 Dec 2026 14:19:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 204E36B05DE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:19:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7FEF31A0974
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:45 +0000 (UTC)
X-FDA: 85558068330.15.DD1ADC1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5195740013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:19:43 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvWgxpCP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797621583;
	b=HjXVdLZSq8fpeNJJN4czEuBCnbx2TDVYHo6B7Ph46Gse44mRDk2AA662LOIHoTr+5Pzm77
	d8yPzNdGZVvaG6llWG9qmjfy0ArIg5yTWwmbUrIr2KEZ7IAVJR7qWgVZIlim9qifaFu+hg
	FAQkSMAz9Zm7t6e6f0aqd+lfGZ/Tgk0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621583;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZlIl2vkEgo2wUaKoUeVsOfd1DdgFuFUc/3kpTRnNPgc=;
	b=kqp3CzPhUY1Wte8/hsSJGeWiHP9BlkYcfSp/Ds0XvoJvGjGEdAOqGURl+9IdCZl18yY2AZ
	GtQwmSArt/0SZyfTVllzOLgH1/UJjp/bUINMvX7vzdTbhlVHnSmgAfYZApXckyUvQRcTcs
	m4V3YuEW58nZQa1asLDmfn9OEeDEGL0=
ARC-Authentication-Results: i=2;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvWgxpCP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of devnull+ackerleytng.google.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ackerleytng.google.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E119F62E67;
	Fri, 18 Dec 2026 19:19:42 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797621582;
	b=YBrw++QE3zHM/8DGbJGFV/qlUDsu/uxhk48pVjgiGHpZuMOV4HX0pEiPF3d55Y5ez/zh
	 Ea+OOr/hlQe0tnrIKe40xP1UndfnQ+TW/sAFepO36MWlKpbRlm/IcYjR1R2Fy36WDh97L
	 7B7GtltF/QV6Lwljzo30WAnBsC9BC+nKh6y/YTdcmMteTGib3THN13hth20HjxYruka6S
	 DuOiWxGES52Bken1y+RaeWzAJAm+EiAmbU0GsbXAua0qW3O3moSdczLS6KjZO3I/cDrkV
	 /NYbcrOmREP+zc/YnlxbgG3SIlBbBeaF7B8u2vcByuEVQxe4MrHxLS/5b+Y4gz2zx+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621582;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZlIl2vkEgo2wUaKoUeVsOfd1DdgFuFUc/3kpTRnNPgc=;
	b=TdHloMfQ7OjM1jQeXyQcDRMfzOnaVjHMBL9XItJye8BQHaaw+TdusoXvrGHxAxxvSSUc
	 eJ7Q7gIl+4/2Kq7+K/nqWC6fcyZ2Y3+K0q45MRZ8Xac0yhJjKiRFdEqZ6tV2Z9KLpixqN
	 lEsDo29FyNS4cnIhk4wL02l1ViUWghWVrL1xpkSocnuIcx8GRQH3UC7LlWsxtstLviPRi
	 kGMwancis/55ZNTJxo1iKY2s3WToiTfr5gxwZM+zLlpox3nxQwdPtqC4MhQz1R25wnrOu
	 CDUvO50G03ZzlsVXuKv2Tyfd0YnFMi3SRGmdlqrZ7gNQXMq1+t1CKLkp5lxCLM8sa7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 938CF1F00AC4;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621582;
	bh=ZlIl2vkEgo2wUaKoUeVsOfd1DdgFuFUc/3kpTRnNPgc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YvWgxpCPVYnqzJjOvXgs+lkKahK24QPEw8Afg7pbt+a8ycYdPbKn86CiU9qFHlwOR
	 97wy68htszttO5K6Ed7pdfiRoMTlbtBHV2LqQkoZOnThHEg+AhS9Iu2CH1QaWPS+rg
	 ZySsK9BIMPFNC9uuH1jPkY2KrSWXxc1mHui0OobAVOh7hCXXESJWlZv99BRjn4RS0i
	 JD6Ys6vkWQiJtuBfBCYGKR6fWR/0bLk6ep0RbuMfXvpRP/cBfbLLchDYvzSprJ8ws0
	 CGbe5Obmo2G0jnZYEFnDjVDueIsoZqYXTA8qSWnaYxULtmtsYopu8Il5YpW9dBrgcP
	 bOl9vTZaAMX0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2018C5549E;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
From: Ackerley Tng via B4 Relay <devnull+ackerleytng.google.com@kernel.org>
Date: Fri, 18 Dec 2026 11:19:31 -0800
Subject: [PATCH 4/5] selftests/mm: use barrier() and noinline from
 linux/compiler.h
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-mm-selftest-cleanup-v1-4-cbd99a2afcaa@google.com>
References: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
In-Reply-To: <20261218-mm-selftest-cleanup-v1-0-cbd99a2afcaa@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Shuah Khan <shuah@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Miaohe Lin <linmiaohe@huawei.com>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Lisa Wang <wyihan@google.com>, 
 Ackerley Tng <ackerleytng@google.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797621579; l=1296;
 i=ackerleytng@google.com; s=20260225; h=from:subject:message-id;
 bh=hp/XBw+JYyOwN9Q6uu4DPG1Gk0bgUHHQB+ePevG93tc=;
 b=Nd4CDkPgEBpFR0EEQ2HneY4inhkJ1Sb8PKPtl6NX8zLhJwjoR/XnEX/fAYahm/ewDnmg+6us/
 wPhoOal4UJ5Dr1Kwi8mjOBU3+Mqt5nOTVEbywiBo8OM8PLxrtaULiPH
X-Developer-Key: i=ackerleytng@google.com; a=ed25519;
 pk=sAZDYXdm6Iz8FHitpHeFlCMXwabodTm7p8/3/8xUxuU=
X-Endpoint-Received: by B4 Relay for ackerleytng@google.com/20260225 with
 auth_id=649
X-Original-From: Ackerley Tng <ackerleytng@google.com>
Reply-To: ackerleytng@google.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xyig97ywhi44yntpdiogkez9ad6tr9fj
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5195740013
X-HE-Tag: 1797621583-959149
X-HE-Meta: U2FsdGVkX19rTr0MeD+968S52Gdd3U1S1MFmj5hnTXEBz0HvdP80nQ7NjYIhYx0N4cq7BfuaOSospwmWb4aIzBHKLxB3pqYVU/KpCEOXIwEyEQrr7v2dDw45045uUHwlgZt4g9t6NJtMPmm/EZuWgQLD+lLOKroOEikdLJu/jjdcmBhjVfwPunJyyOl4bSB6ibZTLAspmjzJcSO3cLmM4ocLLM/VmoK20SJXyIdVMzQVsc+3eRIepL9sDTtWfIjRQ2n/SNMgpfwcoG2hlWYcXjrUxzUn95QUC7hITSV79IH70kEj/N8I3DWCpVmCDXNXjvkxxOwLbVBZDaObv53JtD8wNAPZKekYTFTHKWNZKKsx6fdoOojfZFvLrjAovxObj4YFQxVfscgzCdHsFqA8Wf2eSwCFKQ+eeu4sh81PepN1RYpI0svsZmXp2sC3Z3IFKJbGZ4ILrgEkatGnsZbhe8h0j42PnLV+dgxAvlaBt0hK0mvoKV508dDcF9dIV68UQWKJiplgtol923Vz19cW3FT0rAla+G8IGA/HP+AgmnY1OwJZDe6WeyrClQAd77cxn9A0ZnZqbaUnDcmwTsu1KNYWaCByKZGcT0Uzo+PgxtBKvOqh7yEmvKuL/oQ54hEhfwjQlmmNwwIldIAdY26ch1Rv8IlYvAvcGPOVqdfg+ZmyVfNzAux2fwU6LUintQe+xkgKtDBAdccvhdW/MdZ/CJhQx61VeEEjTn3CCX9X39AC9TeFdabwQmok0SAbax6LrOKYXxebjI1J3jVyyw4aEp/Ry/brCW/Z2pWmljDHOWFoz3tem0oQi5VjhC2ZyxDqlB63YXArtxgfIv57bPvpgqx47h00iOCPc7l+sar5cd32COBvGAM0YmpJ5bJc+ArPuhMVPbMxJUzqyscRWjrzEU2+EtREnrBiePCi0m7+zOniUDrlswtO76jhHO3LPxkdQBGp2U/a8gs1LfEHsSo
 ijUSUrL8
 REctRvEKhi574QOI3gcaWUY+6pUvAi6sFp4WNYc+0snU+Ldtifh+mGm5qTDWKLSTA9gr0jsFN++ytFrhEjOR7j2TGPwvQIDFddsVBU3QprbiJxjBgMAv1CowA83bk0NUMEbTH7Z2ewurX6DJzqaPnGfDCTpW73iB0d4/36qFX31nNWR9DWBer9Gjwshm91wVyANuZR3tFcUHzDl0wg3Y2VbMsciu9bjNGsboA16MxkP5FV8x+bj/y9EIMCxWdI5jlVyOafEqdjwb43IC8/jaBNsZIHwTKRKnbqzFqKdmJ+FdwM2DiwKorXzbchLFaelWRMIL5QrNv3LqtQAv4cNsuDjqHDQ59ve6iwkEa8oQ+7mTGFTt/xXHLL4XSpc2YIi5k6jAi6HWN5k1TjnRcs87MhebvB9Kr1lwXKF+NjVkDH+JC8SuwODlmMpk7SUcp08Fh4TTg9tnwhEFVeQrpnVaS0++V6V0UKK9MBHVxbao3JjWrd2FeXybDg4n9+F8Zn/Bx8vwHckZ8zJ8Fz2UbSEfxUUUyJohYehaZfkAa6cE8LbjeNovUl+er1lpLulGM5AYj+ziAjdhLed1eFHAxGNrO1dnK5CqKsAHKDP/ERfwqEMoFpSKj8V/uTT5/YkYSW8ZnJIroUVFPUzqAuxQrBQ5XnUa2UOjzy5e4B9+4a3/u4wRxEuuh1AmPXk/50ws3yMtseuZZehdvsmwS30TDozLLDliYMD6UYPYHrYzVAiLcLUJk74QIjHMFUde9FxwX/ZxBhKxzqoHEFEKA+10AVaystsOFzNeVRq1HWQKxGahpL78WbIIQ74HFY2jeit59ir3MY9jr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ackerley Tng <ackerleytng@google.com>

With the shared tools headers in the include path, the protection key
helpers no longer need to define their own compiler barrier and noinline
macros. Include the shared compiler header so these definitions stay
consistent with the rest of the kernel tools tree.

No functional change intended.

Signed-off-by: Ackerley Tng <ackerleytng@google.com>
---
 tools/testing/selftests/mm/pkey-helpers.h | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/tools/testing/selftests/mm/pkey-helpers.h b/tools/testing/selftests/mm/pkey-helpers.h
index 25909e3b9f7d5..6e8fe06dbf7b8 100644
--- a/tools/testing/selftests/mm/pkey-helpers.h
+++ b/tools/testing/selftests/mm/pkey-helpers.h
@@ -14,6 +14,7 @@
 #include <ucontext.h>
 #include <sys/mman.h>
 
+#include <linux/compiler.h>
 #include <linux/mman.h>
 #include <linux/types.h>
 
@@ -78,11 +79,6 @@ void abort_hooks(void);
 	}								\
 } while (0)
 
-#define barrier() __asm__ __volatile__("": : :"memory")
-#ifndef noinline
-# define noinline __attribute__((noinline))
-#endif
-
 int sys_pkey_alloc(unsigned long flags, unsigned long init_val);
 int sys_pkey_free(unsigned long pkey);
 int sys_mprotect_pkey(void *ptr, size_t size, unsigned long orig_prot,

-- 
2.98.0.rc2.307.g244b56dba8-goog



