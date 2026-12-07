Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD71A606A332
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Jn1ueM8i
Received: by kanga.kvack.org (Postfix)
	id 858286B05BB; Sun,  6 Dec 2026 21:39:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8309F6B05BC; Sun,  6 Dec 2026 21:39:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F7A86B05BD; Sun,  6 Dec 2026 21:39:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 32AA06B05BB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:39:06 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id ADBFEA8513
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:05 +0000 (UTC)
X-FDA: 85515629850.08.979C01D
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id 2335520007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:39:02 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Jn1ueM8i;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf13.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611144;
	b=joT3+ncHSDKeE3MZHEfFPg07PZWJLgl3qiaHpum6NNxCTXL/Bh/OKM7vw8gLF6JKHxb6IZ
	WSl7w4lvrS99FEl1R43WSuBD6PBoR5cyDG1ot6TQxTIcSmAVqDkpW6ZSW/Tx8U3QjaGpXR
	CKMN6nJVtp3FSu2jmujTwHqgtGS8efU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611144;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
	b=RfB7cZ192gTeUCLv+v9OE0iv/7RpTiH78rwWHib8sqmCLeLplrSo2Y2NZkGZGqSaJspQMd
	PR8b0SnUBCXwO4+H4cO61rx+VgtlsuV0zhO0egotj6zxNCL3xblcNB7eeIhnHQgv2Ld9XS
	ibExyjO1TAaNYzMpYuFCLJw+NRvEImY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Jn1ueM8i;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf13.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so4335044eec.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611142; x=1797215942; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=Jn1ueM8iF2aQE9Euem6dGMX1dEQWWMj6t1rPTfzj8WSseL7odrri2SUfV7SpmQiHdG
         RixgDp1zCCtHTAOU1E0lBN0isd54qpa/xW6J9crCuwpFcm7QcA9tJuRQgHb8pu/YYAXC
         V5HFkErbsbCvsvfxaa8umzrKJO/NfvOTuAlrujz+go6RFcAeFhnRWmkoIYLd12H2QOpQ
         I4a5kJVc7TT+3lpF6T7fuZ/l9N44jRNquiEdeJGrOpsj4V/4AiLSqSNzpOF6+1Hnmd9x
         +9W5/HXitypMHaaiRuobfCDlwT75s0M6jEp6hPQlGBos0N+5Plx/Xqw7fa/XLo+bACtk
         yDsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611142; x=1797215942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=Ti3VNveAWg16M1fHHMpPu0aHrAU2ZzhbhLwj2n9+WM12QBRx9xeC3pOl+Gz9AUupwW
         t7BMVF0AzfIsjPaBUiTlmKFSMA/ihxYg3ABJM3DpfMFs/8DrZ7H3PTZlnFFct7SseB6h
         Srr8LP13WiOcnHuAc8I0CMRL2onN4cIvStNuQdGSU0PcKxCVA+YzBb1MXZVTlZ/cQ79J
         OMqki07ja8g7IJxe65t8xkaTjN264QzONtsXidsm51EXduqVZ+nXCbUoESQDi1fEK6R1
         NgRHTYEhxptMEJK8eq7TG1lP1WIou90pD70RUwPvt262kMbM0U/C98sZVyJrr2x4k0oe
         Ks6w==
X-Forwarded-Encrypted: i=1; AL+hErF2HXKVSROgJvtvVefvvJsAa+EHmYyOXahMpiA1uzI+QdckUdZCyaiMm3xJTKbqEBYMHbeEz3XIZw==@kvack.org
X-Gm-Message-State: AB4q+uE2bSYbq7ZrKK4ESUyLCzP3ySYuoNuPkXLFI+DxsU+z3UAy56gp
	w7tGUt0xjcpHvxLd2qF88CeM400DyRJ3x6ImwqUT8DP6qj2ANP9ETAlijGXK4fxKR4Q=
X-Gm-Gg: AZFdTZdi+GG7CwZphjj2Gi/U2/VQP++ELyUD2VVjuDQIonooMOBvuHti2W7M+ytkGVO
	ibXyVQOtPjU7rfhhxa28qWZhB+gc3quXqXo3xCrp7DhAo+T1P9bAK8GoGe+2Y8oULiP8A7zURrO
	b4CoXNYliAFpj+CIw4SUL0Io/43aHyrr5dd/HefRQAJdIRAyURxqd/kVnXMloDbTVo5am7unmP4
	kOGfC4or+/450igFuT/M+9I64Aipc7htfYpW3A6Wszwq8cTTKQS+T9ggScmk9CAZxkE1FKmyG0s
	3UcwEounSiWSsMeTk4YsAcWdTsY9PQTZVSKmhaWJwaqS8ZmXR6HwHh8uGY/2UgjlwJ+JeZfEu36
	/oMH7E6eCgMSK3WlWtIM/KJKRuWxUia7IZ7BnBBHo1YQQHUoo2Urb8s5g3SofftYCyFtiHMoz0u
	kCu8oT2f+ddN9IADqVYJtn3HL7kj5nxl3lRgqa5FXaHBn1yzu3p6L6cbTXd8zNgRDRbJ/l2GB0Z
	FTN3lvR4UZGjsAIkVRYfHF8XdoVU6IrFFIZb0Sg/5pyP6D6c0xaJgmjCpfluw+/0DSTZz0nbSrG
	Gc/2OIXsmKSM5fgi/7r2NhFUmDukYKUJR6U4c7GqW3prmtrbDXmypM9LncYT/5EAx7qb
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr7840395eec.37.1796611141853;
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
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
Subject: [PATCH v13 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Mon,  7 Dec 2026 10:35:48 +0800
Message-Id: <20261207023553.4591-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ufucu7pzbci3rnskfnqz9pdbfyf1y51z
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2335520007
X-HE-Tag: 1796611142-425950
X-HE-Meta: U2FsdGVkX19dh2TVaJhhZnrfHIQvZBTuZIP5Rx8oeG2j0XiqezpD0EdgRwr9IZJUAujM2OSKqtYIVUJoPWlwLnwKpp9/Jl+DOyExAqQyMhFzDwkzgi1iMz3x+ToJtTQBrWO8JKwCJdIv5Zlkc3Zd9vIIsdnruNR3YDa14fiV1BD1rBVNAb+gWNi0T4qdXTab7dhFX8+D9tyq27FEysqTq3DbflUgR6Lpxb/HuZLbh5kJTE6dX6gftdfwEzn/4qaBFUcT75FD9bazMUu/6piyESAiaw6qsuNlfOPteAXInp3kTvoKL/2eLLeROjSsg9NDHlgVMQteTbLJy9rr1pYVBdPzD4p2rAMTWZXYQRMjLGflvukofL19L6morD0qjP8LwS1qDPbFdAVTsFMvdbJ647qB+pkAjHUXTzh5sF63Z1adO/hMyX6xaCL1k4Fhg6EcObIrT3K9/d6nLFx1WRd13tbBaVLEcmClNOypVwCkkFQSleV9DdbMh1tBICaVj/NUm02afwHm75lM99N/UwfL2cvwY00LUQfcl26TYs39aCqXJ9/xLEXFWJ/JlPsNIQgl7r6NXu0W2WdcUp0KiWK1SGa0dAAhihti6BZv5l0+TN0CNnw8O6Gfx5szm7xBUauyeoC1M1aZYtYq2rB6M4RUWHmnmiNA+9h/FiJKyowBXMaF4yWu9znqJZ4hWH7MZo11/wwN1Jn83VUbrXinXoAaFxAoPYi2CcGjk//mtm8S7fYvUgp6XiZfdw4blQnYnfaycfbEVgO5ZEsIFjejvdFIl2n/u4/ria8tts9Z9AnWodJRuotqjJiB4bkv6HrYmSscpEza03fiiQ93ZFzZjvu2M6gnknSkuF+raiM1ckTtDz9cfatdCClb8hpuOIUiI8L8w27wlVNhOt81zw/PI1vxoSFVZU3c01Ab72ySPW8fBc2iXqoB7EmJIhUzjPxsJ/x4URnw2dGzZSeIOimy/tO
 fDDxBMxH
 Jlf816hmUU46MEoz4dV3Bg7lAj/doXElHn44Em1A3WXyWpKFh4+j2OpBoz8DORXQPWzNXa9dCjMhB2PbZ/e4Y6DozLxauby3yNpeHS9TpVVww81r8sclQRlOO/3sgllANqQWRru72VGtLq+Onf0GG9vLP9J+MHAJFFcN55p1AtnobR761/40AI9ZPdfw/LFRc7Ld58V3dSxf9Ws8I+QLS1omMtCENOtXHTU131ZG5ekJP51EGjtLE8FECLyer00iNzlT3BFuDfnUeKBmhW9Fqft8KlN/UCpigaMXIk8JYi4G++sfWDKfJ65CsQdIYEM9ryoIHFvWEE7EH4zQgHkCDc95tZv6iVvAJIfNGVI/OWq4LnHmywK8H8FjX+C/EQD2reRB3yvcaI4MTd+kH9+tJveExRe9nywceI+c1u4bWh3tYiSYexGlu3gWYcgFkXQT0P9lRMTlGJx1+S9h+051WyOr+qANghUkKsxNMYYbWMeiwAs6vXGoXQPWim5G0H9UNFIOL3gRnRei4YWRldiJsl5MbCHkN4jOhlKwvx+recHHY434q+wmJSdqIyF/z/8e9EvV5AZYOy+bA3X5ux3WeJQhXmXUeQCPwFp7AdT6WT+o0sIPMKl1tVWY3R7SWmDEdBFRMtZv2hQVZemsJPysHUw5wNFSdx6XnQKBSEsMEvDekQiVLoXIgmyFv15N/NkLZMI1vXlsOz8BAVSk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b1ae9dd7f8b27..b31bcedbf55dd 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -228,6 +228,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -248,6 +265,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, val)
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5


