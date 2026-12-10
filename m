Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 720AA606A687
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WfNnOHAo
Received: by kanga.kvack.org (Postfix)
	id 0B3C76B0633; Wed,  9 Dec 2026 21:28:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08B826B0635; Wed,  9 Dec 2026 21:28:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E954B6B0636; Wed,  9 Dec 2026 21:28:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9A3EE6B0633
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:28:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9FDAF16060E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:31 +0000 (UTC)
X-FDA: 85526489622.30.1F5BF42
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	by imf08.hostedemail.com (Postfix) with ESMTP id DD264160009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:28:29 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=WfNnOHAo;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869710;
	b=eogmqT0fHDUa6GSr5F7MoJ08oLTjSWWaXE2e+xG2MbLvY3d+l+8sy9HoAXIVNr7iaUYj/i
	UmU+OgBJFNAwrJtWE1b5bfHE9uWIZfPwh2VjMOGjilMYcMFUguQyM9VixvdJl950UjT5ql
	mogEo9geO2p5cqRyewNhZbnH5NWOhXg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BwUkJRvLIV6KhXNwslzE1CtGxWMTxcnGaNHUGv8tmDE=;
	b=ussLSF4ZMHKW3iiCzFok0SOoJSJwM1E4+jw+aFF18L66Z/oELPLHxj6RuxBa8HAnO/tPrb
	+FEDJB3WV8xnGjU+RvofDTE777a+sRdH/zRImQ0WpwINF19V4BuckPxGzou9DTTZtXaSsu
	Y2HC6GGcGDIfyMUiaq1MfoFZsdtVA84=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=WfNnOHAo;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.45 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-91c847584b8so5397246d6.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 18:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796869709; x=1797474509; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BwUkJRvLIV6KhXNwslzE1CtGxWMTxcnGaNHUGv8tmDE=;
        b=WfNnOHAoLM5rrYeLb70hsQzIDdzWlnX9N6FyoRO3GGKifXY1cPlYnU07ciEnHpAltM
         7e/+jYWoYkaVSFiwK94wEpJdgq8B3Y1ofLFYgi4kGuBt1e4Y79fNT8tQjdhYi5YpQbcz
         NcKvOxzyA9ATmU43/txYSCubO+5k+lw6/rfvDrXUpOvin/UJjQU+V3m5DXDN0a4Ig74o
         p8dL1z2JM7co0tPmWxE6gNuLYfMh/+y03+Cg2rs7gsCZKA6yzbIN01y6na7EA5uEvzGd
         mvvK9fZzulZzd9dzSQnjiATCcl7VcZ+dqAYsv164176ZEuh8kC2nhSaV/PJFWpibvzUB
         WqeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869709; x=1797474509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BwUkJRvLIV6KhXNwslzE1CtGxWMTxcnGaNHUGv8tmDE=;
        b=yAzMOcAv/yK+cNay+ZoJdmw8sWo2rOlfxRLTdkLUKM/O/XDal9MLRejSbfIkVvMGx9
         kxeFMEkCN76REzCK7DkRsWu3q+rGOVgJcH+0NjOdJirL51+5P9uGgo6uFKQZboHvRiQ3
         pQqM4ZZAhfquP7cvSzQ6m9B9gwUfKbjDsPN/9UWGVGCfYv725mGtlW6BzNhLlWlQrCs7
         SR3JcehByihG5CkkO4XIlN4L/XgZEi1sgiAeyMIF6JYXbHL7gqp9L3cs6+4SJZRn2qpS
         Dj/B4QdlI09SMu88BHCGKNWtlKruYJWbISTuPitFoKSolXM0oakxTgr8ndqeszf9xdKX
         3U9w==
X-Gm-Message-State: AB4q+uFXbq63DEEo0vzltqMwN2uItCHYJ4UEQlyIADBsgbTj6u3kI4dz
	HLsW/jfg46Obwik+5VffuGnzyf/zS1ERXUFC7Tu4msPOkTYRn9wKe0fNC26cqZzlMtzf173q0KB
	cS63L
X-Gm-Gg: AZFdTZcGty5FU/xiTibNrQ8AI3BYkOHDxt0DzjONlq4Xn3lh8HwLAzDSngHzHEto4u+
	L69M/dmFpLaJlKYxUOOjWuSCj/4M/ZwudlQNlUaERtjYxfhct8G7/+ur7UyRvTG94qNAYJbJXJw
	GVqLWnhp+NNhHyrqySBXe6D5VJl3wyWTEUei0UlGqQWOZ7RfBqxFFXlWHXKo6fFuF0ypwZ1/Mr4
	xbU5wuWCzbVoE8pGK4UKBrUuiYWLpp6tNk8lII8YojKZ5xHxI8Y+y2YeUAF8aKCridmrjRveLeF
	L58BWk9wKaFvxme3cH+w8Y/wL3ktapAc0qXa2rIcb82pKpaHy9j+ShpTj25HqyK2fj3vKAQ7i8J
	3oucdctHsQkvtXlksKu8h8r+NkdT+c7rgBiQywjLp/U6D7tW2WMRJKFJ8r1XaoDzjSf6uvkIRVC
	hQoqOg/nN/OuCwMeSkTCqawVn349+fOBymO3YudXsp8FVCZTtCqFNdtYq24iio0d14hQpqIeT9h
	wRBYDKUmsj9nRdGZ3dFApE8ErBvbT3Zo6EXN2mMsn2XvzaQPF/vWpCwpJbCg27dml9OLQewXzwt
	GI2BvqNE8dzOrpMj+Yl99fLShTMkV1MELWJ7Bqc8vn0d8K1MTLnVp/DSZLO4EgMIWIreQyjXBjT
	ETiG0fLXV7oJef0hrraxFLoWU/Wm3
X-Received: by 2002:a05:6214:5d0c:b0:920:f523:a79d with SMTP id 6a1803df08f44-923d267183dmr26407306d6.12.1796869709080;
        Wed, 09 Dec 2026 18:28:29 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3126023sm31384066d6.12.2026.12.09.18.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:28:28 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	ziy@nvidia.com,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	lance.yang@linux.dev,
	usama.arif@linux.dev,
	kas@kernel.org,
	akpm@linux-foundation.org,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	rakie.kim@sk.com,
	ying.huang@linux.alibaba.com,
	matthew.brost@intel.com,
	byungchul@sk.com,
	apopple@nvidia.com,
	ljs@kernel.org,
	surenb@google.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	shy828301@gmail.com,
	hannes@cmpxchg.org,
	yu.c.chen@intel.com,
	yujie.liu@intel.com,
	raghavendra.kt@amd.com
Subject: [PATCH v6 7/8] mm: use BIT() for change_protection() flags
Date: Wed,  9 Dec 2026 21:28:04 -0500
Message-ID: <20261210022805.3519876-8-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210022805.3519876-1-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fuec4nxjb1x31th6kq7cowqdj364qemd
X-Rspam-User:
X-Rspamd-Queue-Id: DD264160009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796869709-850667
X-HE-Meta: U2FsdGVkX19ASRWpBHjnM6Nj9ieptkySCuuvDh3YAZmaPCOO9IRMjL3190+qaRqBwVaWONlCQaPbVOgdiK0ps23CzG/hqCeE4Fd7YTvMWFqLQVUdkPRQh04us1JbiJnWauyF4LisksJNpnZjhcE5FPUNlgqLmEG73w9kxxJ4mgJjEj9VL+C5eTwa0oOL4Hlj3+aEO7u2LapRyX5tpCtydrHsQRpzwQwYtLHWnuD6ef5NhusQzZ5lGRKoe3JHNDyn3fVyfPZMrGzDSGCVdqL1a+5f/HI1hiQa92C2jMxMNO3ks/sctMHtMHSKfC7y5mwXGNeA6VSQSgxa0XQ+v5JUlFIwELUsjuC01YPikwpktjGSYyUHUCMK3nxujiEgAiSmC+0/ZBS1wI+OJ5enmBTw5bUNv2oQhY7h12EeguVx6oo7hCt9sbQya0JTS5D/flTE+h/ep8U/T9ebvVJry5twey5RGL8pG7oy/SnsrigNvI40TbwVPwGpb1lBztUNbIOPgbLzFScL2D6+wuV+OhVzyPn814n+5xyLgcgySD0AfBPsa8Y2azrszGZjQpCvwZw+6/c4h3WS93T+tfAu+/HgP7Ik2YLWVvIbkTHAYz6TU9SMR6qEmK+GcH5aZdF0CGwPbr59s7xciOYRlCWNbTBx6oJLqNzuERpnQxmhGFCSx9hR0BMDuolu7QVAVcJGdYTvC8YlK47kwYe/BcJl/XdMDodaYcGWd5TFSFpaq2YVfTOph+td9/q5u23sBIwNeKOObAHQJIbPYCnKf9qF//SfxqS+HBuASr/iUtQcl4AB/DwzdVJea08tNq9x2L6XdF03svReq3JrYuSzQwFoz5yMpqV+S8kokBPfPdMBSvVKucUOeTPrQcTOgQOg9kNDikIY4INg+jHCpZg/qzqiZ8QqKKQ1maaBbZiTz15/2bGGsVUiZdEhBcWFhL8h61d4u7OZTZHN1w11zaRCRErNjly
 c7fMjaae
 njPK55c+/ghIGb02xlBlWF8NZG14svQwAs2m6yxUnY4UGGmBH815mZOSLpZL4PQ19Xogo53PU/O51kJ8atOIR3/r2UgIKjnnlS7GeYm7sXGzc2MzCP/Rf4+Udb0K0JtyM1TA33OSbYmi+7OTmfOELtpQMlqUsuWIQjjuWgTg8sLhmhs11YQcCiF7hRL2aj09UYeQ938dKayL5d5x7XOmuJmiC8j0vCHTXkR0tjKrBw9X7ZZmKlicIN9uqu56V+I0IcZkLEE2c/edC2S2lsPIE1IvD/f63Hl3P6zcXvAKCd7ruSPiUHe9N2WJhOUSeHnXp84qB4+w1bijoT4HUrJBnI4LrOvrs//JwAHKMxO3Vc7WbTObC0rTkrE2gG7rTHZOssAvFhEcHe5b31/DwZiYJiITqesbrhveD6ipOGtnhu0TXmjqxYDpbAkJCxONJwpJglN/2nNPjYbBEwGPrl6dJvREQ1xIK2+MGaaL7PFKmfAmy26nW3VU/myNAMYNP0GLzgBogxDs2ynXov0Vsmzdz3ndrVQhkRF+59CvW10V4vH69r8r7HviDhgMWG283IL/JAwPz+mwxGLBksnVcs3wXSjKtowB0LZwjLOdmFVIZanB714XZsiOqbQ4k3iABvwjF0lMX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MM_CP_* flags are individual bits expressed as open-coded shifts.
Use BIT() consistently for the complete block.

No functional change intended.

Suggested-by: David Hildenbrand <david@kernel.org>
Link: https://lore.kernel.org/r/9b5e1573-6fd8-48a5-a274-a6e7ff83d2fe@kernel.org
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 include/linux/mm.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 69375ccb7b40..558dd55329a8 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3673,21 +3673,21 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen);
  * because something (e.g., COW, uffd-wp) blocks that from happening for all
  * PTEs automatically in a writable mapping.
  */
-#define  MM_CP_TRY_CHANGE_WRITABLE	   (1UL << 0)
+#define  MM_CP_TRY_CHANGE_WRITABLE	   BIT(0)
 /* Whether this protection change is for NUMA hints */
-#define  MM_CP_PROT_NUMA                   (1UL << 1)
+#define  MM_CP_PROT_NUMA                   BIT(1)
 /* Whether this change is for write protecting */
-#define  MM_CP_UFFD_WP                     (1UL << 2) /* do wp */
-#define  MM_CP_UFFD_WP_RESOLVE             (1UL << 3) /* Resolve wp */
+#define  MM_CP_UFFD_WP                     BIT(2) /* do wp */
+#define  MM_CP_UFFD_WP_RESOLVE             BIT(3) /* Resolve wp */
 #define  MM_CP_UFFD_WP_ALL                 (MM_CP_UFFD_WP | \
 					    MM_CP_UFFD_WP_RESOLVE)
 /* Whether this change is for uffd RWP */
-#define  MM_CP_UFFD_RWP                    (1UL << 4) /* do rwp */
-#define  MM_CP_UFFD_RWP_RESOLVE            (1UL << 5) /* resolve rwp */
+#define  MM_CP_UFFD_RWP                    BIT(4) /* do rwp */
+#define  MM_CP_UFFD_RWP_RESOLVE            BIT(5) /* resolve rwp */
 #define  MM_CP_UFFD_RWP_ALL                (MM_CP_UFFD_RWP | \
 					    MM_CP_UFFD_RWP_RESOLVE)
 /* Whether a MM_CP_PROT_NUMA change is for promotion only */
-#define  MM_CP_PROT_NUMA_PROMO_ONLY        (1UL << 6)
+#define  MM_CP_PROT_NUMA_PROMO_ONLY        BIT(6)
 
 bool can_change_pte_writable(struct vm_area_struct *vma, unsigned long addr,
 			     pte_t pte);
-- 
2.56.1


