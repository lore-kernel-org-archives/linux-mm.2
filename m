Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0282E606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=e9xl4F5K
Received: by kanga.kvack.org (Postfix)
	id AA1936B05B1; Sun,  6 Dec 2026 21:38:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A77A56B05B8; Sun,  6 Dec 2026 21:38:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93FF96B05B9; Sun,  6 Dec 2026 21:38:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 50F906B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:38:18 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id B718316089B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:17 +0000 (UTC)
X-FDA: 85515627834.25.615A4E1
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	by imf22.hostedemail.com (Postfix) with ESMTP id DF10CC0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:38:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=e9xl4F5K;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796611096;
	b=xPjNFXv/pzWTx/K8LH29hJjRaJqE4UGFp4sTJriqiJ9guCO8W1Rok74bTohDXagdaMWtsw
	b2JDHN5qFUlYef6a/+UISCtZTU7D4pncmLItiEVaTjU+04XGgHa9lJricBV5+pG1n71g51
	L/FDyfY7nurV4OZ8zBTu+q9MlUQ6lDU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796611096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/pgOceKe4hdGKna9ezGYz7lpa56ihrPV2EMnpjGLQe4=;
	b=rjRfXkoBK68yzKKGoTk7DhfTSiwVNMtKE37DAZ5n3pnJZGSvu2sohDWzGXJMSTpV2sYRSr
	gagwvogOD1cUFEzjS1C1XzeGl2XHChpA8+/WkxWhhiBQlcbqcvZadIWKXeJrsmawsP18+g
	2I7gDhTbTlmauwnKpbAZC9qMDsSGhVo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=e9xl4F5K;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf22.hostedemail.com: domain of cuiyunhui@bytedance.com designates 74.125.82.169 as permitted sender) smtp.mailfrom=cuiyunhui@bytedance.com
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387504e1934so2999562eec.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611095; x=1797215895; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/pgOceKe4hdGKna9ezGYz7lpa56ihrPV2EMnpjGLQe4=;
        b=e9xl4F5Kr2Ex089sVLVkFFo3BHPoYM+zmHWFMg/bFuBffDKTN6HCcb+pXq5ImIS2k3
         Bt6tu2/5wNj1TLfOVpLIVnFv69tj5fMLMWiTRUTyYR7z1MI9bInXxeU3SQFji4U7N+nx
         8MIrQ7K77jrZ9VXnibyw/dLGKl6lUbUIoN3RESg7Id7mZ+PSVUeZviwFsXu5GVvHFQgN
         AxRspYNuTjM48kWWJiXVPthueEKEo9ziPl0KlgnD3rd3Y19Fz5c+j43r2frzr9LUi9J/
         JQGQXBBOpJ3ECJeheI3ALl7IRvX/8xA3Hod1LVWjz0lS1N4q4OBfMn8DwngYRg1y0RP/
         UhSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611095; x=1797215895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/pgOceKe4hdGKna9ezGYz7lpa56ihrPV2EMnpjGLQe4=;
        b=PvlnBDQDWDj56DPiQhdVPEpXrCN7O+jLExiL6ueIdhI4hAPd+9VNsiviQpe9rRwP2t
         Dh73PBLVIE6IZ2y2jCBz7hjNfDsteHtcl7m6xYTLrKK15fru3sz46p0p5uJTwECaHy18
         aJ0uJDUQcn4DJoIFCb4GkUpdE+tjQ4HlHxkkw5LN1ZbCOBLMMh+n86Y1WqaoAO6ZjhwV
         0ChlyxNPPeTALvZF64IuzLlR0HU+tBCr3UNi6PJHRtPgq5CANomxM1CBF/0C/KdoQ1kk
         r9dJhBAMokJ6qlZTI13evQEbNFll8z1jdvznmJyo5mar2e6EvsDFrXHElmQFXBpFaCPF
         cshw==
X-Forwarded-Encrypted: i=1; AL+hErFwx6bGl1Gf/iGHXFySKs4LDJnU5jtzdY0KkCxqkXlQ/EOasoHPMEOmDCEw2//9s0Ed0wcQ9mwppg==@kvack.org
X-Gm-Message-State: AB4q+uGi/gsz4A+TOTBbHrxlR2wqE+5DK9XtXLAQNjjZvq8WEImofXSS
	I6be9ry4RdmU676AmAEQvBxlAiOhIVc3l0igObOi2Tdz0BpE8ELozuQ4gfpJGLaCyrk=
X-Gm-Gg: AZFdTZe27Any2em7x4ff72xrnv/UT86iCVxMYxD7Mf52tqOKILp5W3iquPPPmMO07g5
	9b3q0sEjwplQn6EpKibhSKxpJon42e2R+fadfNVFmlugUk5yiOxWHkJIoSZ4rVXgcFjcCfhKSZd
	bhA3ninXI9LpHAjBNsRdviEhaQMXvx87NeP5+hCN6ZSUkzwMJMbdB3e2rgioUIr476+JBWzFRzg
	ZHwk0A7AsfiCPK0XOAzQ7cGbP9+D6JS4U+HFxiPfki6VA3No8PbrYQVu/GI3UHK1c9Ft8l/vPCT
	8XGh5d0SxpQQ/4J4XLwsDPmoNLiE6AYl6HIc7U5EfzwH6naNjF9gxB62E18WYdFlzcv1pdlQPt+
	wYJB2sCWO1aKtN8O72s3It4pMYrbP8N4svJHRjv2/Jlo+mYzdvXb62GmNGtYjcPzfu6HGA+JVfQ
	Yl7Gs8cKp030wIbqJfpFvwShLM7K5zDdVpqIssOLMuvysQu4I9glWbLmkRPBEQEWq7X3KOhbMZx
	IGyPUnBpBX/g2lLqeVOPKy6aUY+8C4l9PHNdYajZoF9vN8JwCt40EVeT4FGrh+ZjrorjvGihrqA
	lcB93B1MGzOky1uvpK0lOrAbYrqEe7t2D9Cc2+9/gsYlKCKBHdp96b2zanK5yz+5Vpwg
X-Received: by 2002:a05:7300:4628:b0:385:e4d9:e0e7 with SMTP id 5a478bee46e88-38751fbefd9mr10689758eec.5.1796611094392;
        Sun, 06 Dec 2026 18:38:14 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.37.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:38:13 -0800 (PST)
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
Subject: [PATCH v13 02/10] riscv: add infrastructure for preemptible this_cpu operations
Date: Mon,  7 Dec 2026 10:35:45 +0800
Message-Id: <20261207023553.4591-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: DF10CC0007
X-Stat-Signature: wjw8e14wm8nh9ysm3psmjfcfas7yzh6q
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796611095-919001
X-HE-Meta: U2FsdGVkX1+PMgee947JawgmWreW1hmD7pyoNvGBRy7GUp2qp5JkCmBcGjxViyzkjnOoBtum1D+Wa5VjAzU03ZrLuG57mzOeFehDO4UELkPl4mb76viOwSsQ1AE5O9Sx1DeH8lj89FzKe+S6XAu405+HoXWZi32BtNA0y9H4BuGoXYxJXzhckzi9JmBXf/O9jgFfldyDJ6a80S6Q5c0XmNXHEiJzwNh6/wpXYszGhsLC1yAAFtMykPdiCbpZPNCGJ+HYQcEsK58kF52yalqjNvSecVxCWfepQ7o/Ygge5J5eTfA08MPwMqZemykn2/kdZs5XZQJASR8UTenpFfuH2FbWmT3xdbaNux1F9nvZ8JVnZeqQR3WArks9yw9KnRSfteYtJLeAFhvVQGQRkrWYeo7+zr4ZpRX4y/Mhe4dngEf/0eeeGERjQd8pmYONzqTsCYjrfaqX0XzQHJ9t2Ul1kL1Szi3+AF0wFYb/yBT32cRgDsTOIm5C5UGMv9fFxahDGmGPN8lQYTevC01iBxGikIMeGvyW/vuAPronS3IZcTik5sebTGuX/6fTwWr9G2/PTnI5xkQqNK42LzLMEx30HiwlXo/DXVpaPz3UJFZIuEJpeClFkFeYCxGs4nUaNJJtVWAWCX4ndp4N2NDA5FAZGYULSpMJTVvAOPBarww5Bccm+cNhFDay9X6ogRjnB8E5dCZ83OQsLO/FjUCzcj0uWd/bjpTJXphtrP7jgZWbnKYPs+BURyqzWzmtD+kkIrOuOeiYDfUzNPJR1JjvIPMBS8LfV5JanqBNYKjQfzDXHz07VS9D1xIa1PAQ3AFIoKS2O1TTQzH2JJ47Vnor1MsnUfKnQ67DRacklk0FMjUWRoGRV5WeMt5/xRh9xRSEmSyHa9QQmAlTmAJMu9ukGo3SGlinadwlB4oxMtCJHSTyuAoADdNbntneaE4tHTsmnK6YIvjNYrAh9IfAqteywLm
 1/2ejsAL
 4a6MDas7+9DPPGc3jHfA1UkZdMo20Hly3X5xb9E3pIYKFotadsSX3GcBLVSQsVeY7/WaCxdGmTO65Bzc2aCcdM6SFHfwVPEJ7N2O+a0kpbObe82rHzVbVdpMDsukMIypfZouG3amZ4GAKdr3k47+/3HP6uXJB3+pNWhpFOnS3CI+yjVbkra2mL7I1u51K5Hv+k9bokH4YpaysJOQPOTSghR7BhSvXBYlxZdYu6S1PIi/zXyQGf9Cu/5n9YwRgmimZkpo7h2n5/+kBJCYGA3VXPuMDl0hsy4KM20DOsgfDlIR2Qh+EnEmlsJpof1Nb9+cpcQH/kFJ/yGUIhWX0j84nltCguevzem8DU8tvZDtnaoYuLlrqFj0Umho34btLeF/qijQQR4XG1Sv8ltXuEoZshYs+Tt7dmvUmqJINkUzT7m0YOZEpx3IXeE3DjvpxuOg4XxPk9MDTHgImFnfFHEO+HA7CL0fGpX/rv2F1Z/Ql8rUd4clZ/N8jTpZVCQUynNS4a021JhMHw2TGLKh2w0ssJSb9WEWkYs/YYU/ipOqdCk6gVQlxjINVjSvjifDlFnNcH/8CCk90mNjdz83MpVLH4oNFzRIgdvEk4jOJDE8cItDKEmnK6MkMj7PKmv8iBvs0iPisL5XaA3SmwCxA66DT0EEf5Cf91zpK1X7IAv3RpiHcHpC7U4CXCfp0cVf8ofMx3C0YRprcZ2uL4Wlg9954D3T5JDPKNbWSaaWI670E2fmcUoA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Generic this_cpu operations disable preemption or local interrupts to
keep per-CPU accesses on the current CPU. Provide infrastructure for
RISC-V operations to remain preemptible.

Track the registers used for per-CPU address generation so exception
return can repair an interrupted operation after CPU migration.

Preserve this state across exception handlers so handlers can use
per-CPU operations independently. Make the entry/exit protocol available
to NMI-like paths, including SBI Supervisor Software Events.

Suggested-by: David Laight <david.laight.linux@gmail.com>
Link: https://lore.kernel.org/r/20261108213254.67805ef0@pumpkin
Suggested-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://lore.kernel.org/r/avG07pmpcLGkq5i-@xhacker
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         | 21 ++++++++++++
 arch/riscv/include/asm/percpu.h      | 50 +++++++++++++++++++++++++++-
 arch/riscv/include/asm/ptrace.h      | 26 +++++++++++++++
 arch/riscv/include/asm/thread_info.h |  8 ++++-
 arch/riscv/kernel/Makefile           |  6 ++++
 arch/riscv/kernel/asm-offsets.c      |  4 +++
 arch/riscv/kernel/entry-common.c     | 30 +++++++++++++++++
 arch/riscv/kernel/entry.S            | 17 ++++++++++
 arch/riscv/mm/extable.c              | 18 ----------
 9 files changed, 160 insertions(+), 20 deletions(-)
 create mode 100644 arch/riscv/kernel/entry-common.c

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index 06ac38f733b0a..f39b49faae18c 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -81,6 +81,27 @@
 
 /* Common assembly source macros */
 
+#ifdef CONFIG_SMP
+/*
+ * Save and clear the active per-CPU GPR state on exception entry. Entry
+ * paths which bypass handle_exception, such as SBI Supervisor Software
+ * Events (SSE), must pair this with pcpu_gprs_exit around their handlers.
+ */
+.macro pcpu_gprs_entry tsk regs tmp
+	REG_L \tmp, TASK_TI_PCPU_GPRS(\tsk)
+	REG_S \tmp, PT_PCPU_GPRS(\regs)
+	REG_S zero, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+
+/*
+ * Restore the saved state before resuming the interrupted context. tmp must
+ * contain PT_PCPU_GPRS from the interrupted frame.
+ */
+.macro pcpu_gprs_exit tsk tmp
+	REG_S \tmp, TASK_TI_PCPU_GPRS(\tsk)
+.endm
+#endif
+
 /*
  * NOP sequence
  */
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index bbb88a42b48f8..008533fba57ff 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -3,13 +3,61 @@
 #ifndef __ASM_PERCPU_H
 #define __ASM_PERCPU_H
 
+#include <linux/bits.h>
+#include <linux/stringify.h>
 #include <linux/thread_info.h>
 
+#include <asm/asm.h>
 #include <asm/current.h>
+#include <asm/gpr-num.h>
 
 #ifdef CONFIG_SMP
 #define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
-#endif
+
+#define PCPU_GPR_PCP_SHIFT	0
+#define PCPU_GPR_PCP		GENMASK(4, 0)
+#define PCPU_GPR_OFF_SHIFT	5
+#define PCPU_GPR_OFF		GENMASK(9, 5)
+#define PCPU_GPR_ADDR_SHIFT	10
+#define PCPU_GPR_ADDR		GENMASK(14, 10)
+
+#define __PCPU_GPR_NUM(gpr)	".L__gpr_num_%[" __stringify(gpr) "]"
+
+#define __PCPU_GPRS_VALUE						\
+	"("								\
+		"(.L__pcpu_gpr_pcp << " __stringify(PCPU_GPR_PCP_SHIFT) ") | " \
+		"(.L__pcpu_gpr_off << " __stringify(PCPU_GPR_OFF_SHIFT) ") | " \
+		"(.L__pcpu_gpr_addr << " __stringify(PCPU_GPR_ADDR_SHIFT) ")" \
+	")"
+
+#define __PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	".set .L__pcpu_gpr_pcp, " __PCPU_GPR_NUM(pcp) "\n" \
+	".set .L__pcpu_gpr_off, " __PCPU_GPR_NUM(off) "\n" \
+	".set .L__pcpu_gpr_addr, " __PCPU_GPR_NUM(addr) "\n" \
+	".if ((.L__pcpu_gpr_pcp == .L__pcpu_gpr_off) || " \
+	      "(.L__pcpu_gpr_pcp == .L__pcpu_gpr_addr) || " \
+	      "(.L__pcpu_gpr_off == .L__pcpu_gpr_addr))\n" \
+	".error \"PCPU GPRs overlap\"\n" \
+	".endif\n"
+
+/*
+ * Mark a region where the per-CPU offset and address registers may need to
+ * be rewritten by exception return after migration.  The three registers
+ * must remain distinct for the whole region.
+ */
+#define __PCPU_GPRS_BEGIN(gprs, pcp, off, addr, pcpu_offset)		\
+	__DEFINE_ASM_GPR_NUMS						\
+	__PCPU_GPRS_ASSERT_DISTINCT(pcp, off, addr)			\
+	"li %[" __stringify(off) "], " __PCPU_GPRS_VALUE "\n"	\
+	REG_S " %[" __stringify(off) "], %[" __stringify(gprs) "]\n"	\
+	REG_L " %[" __stringify(off) "], %[" __stringify(pcpu_offset) "]\n" \
+	"add %[" __stringify(addr) "], %[" __stringify(pcp) "], "	\
+	     "%[" __stringify(off) "]\n"
+
+#define __PCPU_GPRS_END(gprs)						\
+	REG_S " zero, %[" __stringify(gprs) "]\n"
+
+#endif /* CONFIG_SMP */
 
 #include <asm-generic/percpu.h>
 
diff --git a/arch/riscv/include/asm/ptrace.h b/arch/riscv/include/asm/ptrace.h
index addc8188152f7..338612cb5d28d 100644
--- a/arch/riscv/include/asm/ptrace.h
+++ b/arch/riscv/include/asm/ptrace.h
@@ -53,6 +53,10 @@ struct pt_regs {
 	unsigned long cause;
 	/* a0 value before the syscall */
 	unsigned long orig_a0;
+#ifdef CONFIG_SMP
+	/* Active preemptible per-CPU operation, if any. */
+	unsigned long pcpu_gprs;
+#endif
 };
 
 #define PTRACE_SYSEMU			0x1f
@@ -145,6 +149,28 @@ static inline unsigned long regs_get_register(struct pt_regs *regs,
 	return *(unsigned long *)((unsigned long)regs + offset);
 }
 
+static __always_inline unsigned long
+regs_get_gpr(struct pt_regs *regs, unsigned int offset)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return 0;
+
+	return *(unsigned long *)((unsigned long)regs + offset);
+}
+
+static __always_inline void regs_set_gpr(struct pt_regs *regs,
+					 unsigned int offset, unsigned long val)
+{
+	if (unlikely_notrace(!offset || offset > MAX_REG_OFFSET))
+		return;
+
+	*(unsigned long *)((unsigned long)regs + offset) = val;
+}
+
+#ifdef CONFIG_SMP
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs);
+#endif
+
 /**
  * regs_get_kernel_argument() - get Nth function argument in kernel
  * @regs:       pt_regs of that context
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 523e95c1eedb8..7889ffe8ecc72 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -61,14 +61,20 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
 #ifdef CONFIG_SMP
+	/*
+	 * Keep the offset and frequently written GPR state on the same
+	 * cache line. Match the state width to pt_regs and assembly accesses.
+	 */
 	unsigned long		pcpu_offset;
+	unsigned long		pcpu_gprs;
 #endif
 #ifdef CONFIG_SHADOW_CALL_STACK
+	/* Keep both pointers on one cache line for shadow-stack checks. */
 	void			*scs_base;
 	void			*scs_sp;
 #endif
+	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
 #ifdef CONFIG_64BIT
 	/*
 	 * Used in handle_exception() to save a0, a1 and a2 before knowing if we
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..1f0639d807f1a 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -3,6 +3,11 @@
 # Makefile for the RISC-V Linux kernel
 #
 
+KASAN_SANITIZE_entry-common.o := n
+UBSAN_SANITIZE_entry-common.o := n
+KCOV_INSTRUMENT_entry-common.o := n
+CFLAGS_entry-common.o += -DDISABLE_BRANCH_PROFILING
+
 CFLAGS_syscall_table.o	+= $(call cc-disable-warning, override-init)
 CFLAGS_compat_syscall_table.o += $(call cc-disable-warning, override-init)
 
@@ -52,6 +57,7 @@ obj-y	+= alternative.o
 obj-y	+= cpu.o
 obj-y	+= cpufeature.o
 obj-y	+= entry.o
+obj-$(CONFIG_SMP) += entry-common.o
 obj-y	+= irq.o
 obj-y	+= process.o
 obj-y	+= ptrace.o
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index 50fdfe75eaf78..9cfd0ee8e6316 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -40,6 +40,7 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
 #ifdef CONFIG_SMP
 	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+	OFFSET(TASK_TI_PCPU_GPRS, task_struct, thread_info.pcpu_gprs);
 #endif
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
@@ -132,6 +133,9 @@ void asm_offsets(void)
 	OFFSET(PT_STATUS, pt_regs, status);
 	OFFSET(PT_BADADDR, pt_regs, badaddr);
 	OFFSET(PT_CAUSE, pt_regs, cause);
+#ifdef CONFIG_SMP
+	OFFSET(PT_PCPU_GPRS, pt_regs, pcpu_gprs);
+#endif
 
 	OFFSET(SUSPEND_CONTEXT_REGS, suspend_context, regs);
 
diff --git a/arch/riscv/kernel/entry-common.c b/arch/riscv/kernel/entry-common.c
new file mode 100644
index 0000000000000..164505962d131
--- /dev/null
+++ b/arch/riscv/kernel/entry-common.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/bitfield.h>
+#include <linux/compiler.h>
+#include <linux/percpu.h>
+
+#include <asm/current.h>
+#include <asm/ptrace.h>
+
+/*
+ * If the interrupted context had an active per-CPU operation, rewrite its
+ * saved offset and address registers for the CPU on which it will resume.
+ */
+void noinstr riscv_pcpu_regs_fixup(struct pt_regs *regs)
+{
+	unsigned long pcpu_offset = __my_cpu_offset;
+	unsigned long gprs = regs->pcpu_gprs;
+	unsigned long pcp;
+	unsigned int reg_pcp;
+	unsigned int reg_off;
+	unsigned int reg_addr;
+
+	reg_pcp = FIELD_GET(PCPU_GPR_PCP, gprs);
+	reg_off = FIELD_GET(PCPU_GPR_OFF, gprs);
+	reg_addr = FIELD_GET(PCPU_GPR_ADDR, gprs);
+
+	pcp = regs_get_gpr(regs, reg_pcp * sizeof(unsigned long));
+	regs_set_gpr(regs, reg_off * sizeof(unsigned long), pcpu_offset);
+	regs_set_gpr(regs, reg_addr * sizeof(unsigned long), pcp + pcpu_offset);
+}
diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e3915a7..bb50317deecc5 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -198,6 +198,10 @@ SYM_CODE_START(handle_exception)
 	REG_S s4, PT_CAUSE(sp)
 	REG_S s5, PT_TP(sp)
 
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
+
 	/*
 	 * Set the scratch register to 0, so that if a recursive exception
 	 * occurs, the exception vector knows it came from the kernel
@@ -281,6 +285,16 @@ SYM_CODE_START_NOALIGN(ret_from_exception)
 	move a0, sp
 	call riscv_v_context_nesting_end
 #endif
+#ifdef CONFIG_SMP
+	REG_L t0, PT_PCPU_GPRS(sp)
+	beqz t0, .Lpcpu_regs_restored
+	move a0, sp
+	call riscv_pcpu_regs_fixup
+	REG_L t0, PT_PCPU_GPRS(sp)
+	pcpu_gprs_exit tp t0
+.Lpcpu_regs_restored:
+#endif
+
 	REG_L a0, PT_STATUS(sp)
 	restore_userssp s3, a0
 	/*
@@ -341,6 +355,9 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
 	REG_S x3,  PT_GP(sp)
 	REG_S x5,  PT_T0(sp)
 	save_from_x6_to_x31
+#ifdef CONFIG_SMP
+	pcpu_gprs_entry tp sp s0
+#endif
 
 	REG_L s0, TASK_TI_KERNEL_SP(tp)
 	csrr s1, CSR_STATUS
diff --git a/arch/riscv/mm/extable.c b/arch/riscv/mm/extable.c
index e252eba55edec..cb64c58148a83 100644
--- a/arch/riscv/mm/extable.c
+++ b/arch/riscv/mm/extable.c
@@ -27,24 +27,6 @@ static bool ex_handler_fixup(const struct exception_table_entry *ex,
 	return true;
 }
 
-static inline unsigned long regs_get_gpr(struct pt_regs *regs, unsigned int offset)
-{
-	if (unlikely(!offset || offset > MAX_REG_OFFSET))
-		return 0;
-
-	return *(unsigned long *)((unsigned long)regs + offset);
-}
-
-static inline void regs_set_gpr(struct pt_regs *regs, unsigned int offset,
-				unsigned long val)
-{
-	if (unlikely(offset > MAX_REG_OFFSET))
-		return;
-
-	if (offset)
-		*(unsigned long *)((unsigned long)regs + offset) = val;
-}
-
 static bool ex_handler_uaccess_err_zero(const struct exception_table_entry *ex,
 					struct pt_regs *regs)
 {
-- 
2.39.5


