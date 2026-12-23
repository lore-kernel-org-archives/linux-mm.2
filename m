Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93687606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 04:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usq+gAXi
Received: by kanga.kvack.org (Postfix)
	id 6521A6B00EF; Tue, 22 Dec 2026 23:35:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 603256B05B0; Tue, 22 Dec 2026 23:35:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F20F6B05B2; Tue, 22 Dec 2026 23:35:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D1ECC6B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 23:35:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 96CA61405C4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:35:36 +0000 (UTC)
X-FDA: 85573984272.14.98ED971
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf15.hostedemail.com (Postfix) with ESMTP id BEA70A000B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:35:34 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=usq+gAXi;
	spf=pass (imf15.hostedemail.com: domain of luckilystar08@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=luckilystar08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798000534;
	b=HECiPhqzxK4r5W/ozyvbUG2uJZ/6a3T2AS8f7NAwuLhamgyKSZt4sZI/UghA/nbLE7II3Y
	/0xe/Jn9xTRmmBQiUGMkgSMSmoqtV7266qJsqyZt4NIasNYhJoJBcdOP+6sDCLS+uHntU/
	c7j10CIzzsNF38rFXdjKRXTiOj7hIS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798000534;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=XZeCrQxi6M+B5V0aZf/oWxqFokG0K0S4G9bZWFJRS+w=;
	b=ch1AT1SPmEdUSFWndjrbvCGBXI668RbGpb5625/EheA7P5URI26soLpzY9S+pCc3Zrp09s
	1GtlK6FlFnElRyoF5sad0NAYMqhUKG5nQ5oKXtxHkPewaj1KL7hG0989NvJSx1jWSOqDia
	aLWAf2SkePlSMEOSjj4Z664sbbIwO4c=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=usq+gAXi;
	spf=pass (imf15.hostedemail.com: domain of luckilystar08@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=luckilystar08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2053457c88.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798000533; x=1798605333; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZeCrQxi6M+B5V0aZf/oWxqFokG0K0S4G9bZWFJRS+w=;
        b=usq+gAXiQdZjc5xgLCN5uOHfuOH6WXbA71DizguZ4lmQu+k/q/WWGzh95LinMuY9SE
         e8++wCQpZovwVgaoLTppZK22JaQMo5Lr6PQLdQhpE991bQaQH9IQL+yAM35bHBgSuHmF
         3Licl2SA9X9t/5ADlyFZYJ3HNsMFW9rJaDlkP56/lWne4H28WtyvIngBo51TiCH21nup
         Wok9zKe9LofU59t6MTa6JvJgeRgSXwbwoK7gZ0Coth3tJwg+BtveY9ORznZ5ghEjZ2Gg
         WjF6Nj2uuTNI0jFIijCOyZwXBsFz2ObUhxtNpwf2wlJdUhAO2VWsGC/zLZT8es3XTUiN
         oINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798000533; x=1798605333;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZeCrQxi6M+B5V0aZf/oWxqFokG0K0S4G9bZWFJRS+w=;
        b=KDeHzNVWO327P/0UPL/d1fwTQkHw1SVyrM5uDJV1iyQPQCqU0HZNJlz0fXFoHdOuok
         NO3412uXH6Z/IQlMgULPNgMEQQNQuj8FwkVvTtBfAPwDfBfVAV2Hy9WYOLOgNYZ0RMVi
         fiZ42KifIhs8rqdM+A26zoA2wKTgDnVMF+ZuxDxm2BJ51P8pZXQ7eSP8zh1osOrI9rZr
         FIQm/X7zJwHMm1lxU8DEocAv2HwCObco4fWjGRY88WyX+MMajSrbG8sKbWMW5atmjuzG
         c5GyUvNMAml1LC3FQakxt0ryILcl3PMdhiGlxs+D1ZDEOlFfn1VKB13+7gk4V73jmiRN
         H7MQ==
X-Forwarded-Encrypted: i=1; AL+hErEyoninS9C2GBOdsyN9uwGcCXVaRiWdjm4FTKuPhUuqCyzB+Kp5auURbtjozQDX+yQlZDmJDVTQAQ==@kvack.org
X-Gm-Message-State: AB4q+uGbR6+4l9zLre/oWwhiCqMF3DgW2nKiCZUepnQtFmvmNq8D50Ed
	Jj6xywRUjuLBVzz5eELVUdwjujZ/gY/YCrMj/mX6JD56vWcoJdMEpvZW
X-Gm-Gg: AZFdTZeMQh8n+tTXZ8/W69sOzb13Q2TYIMsOY7NRDjKT1hSjOWxB8t03h5FH+l0IVpU
	AH+gpqxmo/tq+HrPrZ3+0VD4502RnIGQFCWwleP6+Zip/LlW+uzQ4OzVS8qAILAq1DYKOknWrPL
	hOLwmFWczWuDILpzIcRaQkDyDkBLfc7v8w2PVQXCL0ABGWkV4VOTDvhCyxJhXozSZzXNRAacIc6
	jqxvN8sXMyBrKPd9i5sim29YLd9OEP0sJSy0CAqiTBYG7Rmlmb09bL5qIiGLRilKNP3WFUVlTzH
	KGng5B8wLNxlaVce/Z27kGfLwh253JOn62wK+EEwZEnRP/CQZDATkPboGSbYiWpIVgoY0hVway7
	QQ9CYa0pO6HL6S0nrMi89kpNkXTbLJ+nmc+MJ8GryT9o7M66UCw3vLKV39noan+ubqHE2Lep2BW
	OKfhL5Iu1l0pmPffA/CctFNtj0LesWBHq+OEW873iPwGapHhZdvGaCsWODE1HLEiEpZwAV+KiGI
	kWmxT4wwebv3/8o1oMSYnoFaYx0CWvWicgN/VYPoU87dEJrIrT10kq7h8ydJzg6Z3jVcet7tlNk
	+uwZnnIAwCQ/cOtYM7GLjtf2jv19zYg1MgUZLDWRORUm6DiX1GquQ7xonU5cAZymJPSfaM2jJ+E
	i2nVwOX4BXBfW12vk6nn0nIp1EnUKs2M7taZWnIA6NTI/JQnOb4VYJN1mWw==
X-Received: by 2002:a05:7022:b183:20b0:1c5:b555:1310 with SMTP id a92af1059eb24-1c9b837630dmr3670077c88.6.1798000533323;
        Tue, 22 Dec 2026 20:35:33 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm36913407c88.15.2026.12.22.20.35.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 20:35:32 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Cc: brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	hughd@google.com,
	david@kernel.org,
	baolin.wang@linux.alibaba.com,
	akpm@linux-foundation.org,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH] tmpfs: Keep NUMA node lists intact in statmount option arrays
Date: Wed, 23 Dec 2026 12:35:25 +0800
Message-ID: <20261223043525.51023-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4a1rmtb1jamy8c5turjrn4eme9dyzzjd
X-Rspam-User:
X-Rspamd-Queue-Id: BEA70A000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798000534-914311
X-HE-Meta: U2FsdGVkX1/6ZVVqfxtOvLVemBcvKNgz1kvIG1Kj4hUlAYyXTdJaaOgkW2nscH1xK8NHi6Kt59B1gyJ6yr0LPQYunXTc3XYLyj6hpPYo1xQPJenaPVWux5hGY6wZPcQ1j+9iiSNUZKeMPACDqDmEaOAIOoBVVN+GNpJ3qVcAbH3iDwmyPVisP/71lF1AJryHyQ/0HR7A8aTr7WkvuDoS+TSvvfpVVN8yGZaVNE1AVlWqXLD70d4QAV1z1gI05V9J5U7q8xwIeowZM9Ndw1lupHRS41Td/FWYWhuircM/sQ6iH6Uj7vuFIN3UgKLlE0PPiZE8ixHuX5t0lZEqJHXEPCfXLOgz9yinwR+yrI/XEIvF8IVRw9nFcDxGgWEt1nh30PgibR0cYhtwBgJkrfH8KWwt64g1pXlxs3YcB0Db9dVOJYNsgVC+pCKpOlIWMa29t4B5ZGI+H8y7KZ4C38YPPMdDcvr1kY7ukg+b8DygVeDy6AdYMtomzUJzdCcs4G4GnCFzpwPACMm7qSafndSguCBofYj1wQytjIkLIGEePQ+oDr4qc59lE3KgNmeD1azJcF0ueGKmqD2IUKukRGrRPHjq5CIGJHCscoa4uWlo5KDlP8Ji39YStvc1wHhTvpXmB9x6HDQxCnR+jrEx7rPsceteWjZLEcqT8dSG8J7PY553FwazKtiJRt3dyE3LPO3nU7/qNO5VmSHzPN0O7tRDcQQ07nFE9KW5FeDwnlwBNSid220eDX3PeZy7M/sy7dCIA+bNhJmDmnNKee6T8vuzSmYDjhMbRFL/WW4k8dsxAWwDopbinjPcC7UasyeMlS+FGfXNN57ud/XdEK0DB/xkh5A+DuV69BkKc2cNT2dyTkPfxQp6XRZv9GBNKjrIWKszQ5YgKn8PL+ybfPdnL1H2tLBCkuuO5yUo2kHu5hEWSfJaEXZnbAk/I8SXKvWsgyDjN5KiYvSc4g+h46CFHA2
 rpMQB2q8
 EvavUpktuVH+sYVRI8Jim5qQzuYCAnMCeRuMROTnMCWVHM89pZeuU8heBgbQeQ2YsHHFvu9HHQmIlmMU5g7x6cVafipeCdTZqQfCO/YA0pn7gdvugcldOaUj1G+WS1y5GhSALfzKNbN9pID2c5/zPuVX6MlQmJVCdeeTDmwB/q4NN7GixgPnLKobFJCPgFFfY+vB/4RyoOxE/Olh6TZTnCd0/L1t8E+VHur/yBM8X9z9kufDFe05AadSAJ3yvZlQc/Pwoy8uMclwtxvm6ZHneBe95GH1zAGWe7wxxJ/Ulw8Qz0lQGh8JoAJIJQb6mVFbOkEB2yX07NS4gRJOqAHnPRJ/NsgJJ+LWLWTUO4dqfdg48g1ZZsaS/Aqm/xRw7doOA2Y1cKcKu9cv9NchVPa4vC2i5vkfNPMHh1uVOHP5P19KxA3VKQwKlvEE7rGab72U0cJO7VJ9zD898XgJD6Zj/gt4oagWx+inS8bIDp6xYkz70juH8lAS/0CFdT8CRmhbZSJxFmd6emYg+x0NZdRrbZl7Eep62vT6ijsAFbQL8KZqWKcza71pD4ekne9SStMq1P/JnywFLVxQFtaCm/i+UA2gL5lTD2k59sCgMe6lNThHt9eKm0X0gjfEGDA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ng Tian Xun <tianxun.ng@bytedance.com>

With mpol=bind:0,2, STATMOUNT_OPT_ARRAY returns "mpol=bind:0" and
"2" as separate options. Passing the reported options to fsconfig()
fails because tmpfs does not recognize "2" as an option.

The array parser splits the filesystem's output on literal commas
before unescaping the individual values. tmpfs leaves commas in its
NUMA node list unescaped for the legacy mount listing.

Tell the filesystem when formatting an option array and use
seq_show_option() for mpol in that path. This keeps the node list
together without changing the legacy listing or STATMOUNT_MNT_OPTS.

On x86-64 and arm64 guests with three NUMA nodes, all 23 statmount
and listmount selftests passed before and after the fix, with no skips.
The tmpfs policy matrix went from 4/9 to 9/9 on both architectures:
all five sparse policies now replay through fsconfig(). The options
in /proc/self/mounts, /proc/self/mountinfo and STATMOUNT_MNT_OPTS
were unchanged for all nine policies.

Fixes: 2f4d4503e9e5 ("statmount: add flag to retrieve unescaped options")
Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
---
 fs/namespace.c           | 2 ++
 include/linux/seq_file.h | 1 +
 mm/shmem.c               | 5 +++++
 3 files changed, 8 insertions(+)

diff --git a/fs/namespace.c b/fs/namespace.c
index 24c3751203d7266dc8c3a37cdf062afe308148ee..c2b46e3373b9c1781c795e9ba448348b4311ea23 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -5877,7 +5877,9 @@ static int statmount_opt_array(struct kstatmount *s, struct seq_file *seq)
 	if (!sb->s_op->show_options)
 		return 0;
 
+	seq->escape_option_commas = true;
 	err = sb->s_op->show_options(seq, mnt->mnt_root);
+	seq->escape_option_commas = false;
 	if (err)
 		return err;
 
diff --git a/include/linux/seq_file.h b/include/linux/seq_file.h
index 834daff48b7da905bab4fe0cd9777b5c2e964946..62af463aceb03ee40253b8d09264787f7f621751 100644
--- a/include/linux/seq_file.h
+++ b/include/linux/seq_file.h
@@ -24,6 +24,7 @@ struct seq_file {
 	struct mutex lock;
 	const struct seq_operations *op;
 	int poll_event;
+	bool escape_option_commas;
 	const struct file *file;
 	void *private;
 };
diff --git a/mm/shmem.c b/mm/shmem.c
index 7eca9d89e8c3fa792daf6da01806adf307ff55d0..078d392539787823caa113b07f5485abe6aa36ce 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2091,6 +2091,11 @@ static void shmem_show_mpol(struct seq_file *seq, struct mempolicy *mpol)
 
 	mpol_to_str(buffer, sizeof(buffer), mpol);
 
+	if (seq->escape_option_commas) {
+		seq_show_option(seq, "mpol", buffer);
+		return;
+	}
+
 	seq_puts(seq, ",mpol=");
 	seq_escape(seq, buffer, " \t\n\\");
 }

