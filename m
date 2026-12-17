Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72F71606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=omv8X2TD
Received: by kanga.kvack.org (Postfix)
	id 0742C6B05B3; Thu, 17 Dec 2026 11:49:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 024A56B05B5; Thu, 17 Dec 2026 11:49:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E56CF6B05B4; Thu, 17 Dec 2026 11:49:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C83E26B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:49:10 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 540DD12032D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:49:10 +0000 (UTC)
X-FDA: 85554060060.27.DC7BF5E
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf13.hostedemail.com (Postfix) with ESMTP id 7C08C2000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:49:08 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=omv8X2TD;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3gxIkawYKCJgKMJ6F38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3gxIkawYKCJgKMJ6F38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797526148;
	b=fwnm/QYtGnBqKDIoDG8gaCBlKPy8slemnId+/0TacI2WVrwalop9UFCNfR8RnONGGVCtRP
	50EZoDu+Wd7FjiogqJzecXiqyJC3953gSi2UAQwhrLS55dKx8HW9ixC+dJB+vG7t6GRLJQ
	+XSKkLERaqVyaDYyUivLmE9Aj3MPPZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797526148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LwbgRBIocuY2r5S6KbOdoFn2D0qPFjq7S3whl0jTuQc=;
	b=GzFMO8gEGy9y60wWSZgHcf3aCwzgjjxEIkNfrDcJCh8PUj0Y1VEvFdoogqJCbCo+3tiDjn
	4Ah9WIndzaPscYPCexYxxW3FBBG9kRpxXWozbqkH9wE11V3AvwL4FVRLGG32ecAq0Qg+bf
	6jIWv/unRaqE0l1uN3Fu/EnBxI4RAEA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=omv8X2TD;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf13.hostedemail.com: domain of 3gxIkawYKCJgKMJ6F38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3gxIkawYKCJgKMJ6F38GG8D6.4GEDAFMP-EECN24C.GJ8@flex--surenb.bounces.google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so851581c88.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526147; x=1798130947; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwbgRBIocuY2r5S6KbOdoFn2D0qPFjq7S3whl0jTuQc=;
        b=omv8X2TD761YWbIgNN6PuwLQDnFGPlLmXq7fmXNGarNO4387kJhdA/758YbuHOrkU7
         C9SM9hm5CcnbYbV8Rt9lz9DFykt2m7ciMAgQYLzQVYfHpq27RE85yc0zDMOlror5jTb4
         UEmPc0WEhe+rL2AZbb2HAgvDtyO2u9WnluoBh+3Dj2p/M2Oqy0SWIDgrJ/DZo8UVUIXM
         pShqkvfuyIDrjeIBBpPvgOF72DfTP+tsIWm+SFQHXbpz2hcGXV85dYLMQQQpNZn/rjxN
         XZrUPWueT3I+75QDiHe98o4+vAwBRWgv6ksTI0w91S1ARZANtrkiwS7ERWkybz9Ay1NL
         WJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526147; x=1798130947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwbgRBIocuY2r5S6KbOdoFn2D0qPFjq7S3whl0jTuQc=;
        b=aO/KTmeHFQCkqZxP79n7A0D0tYdOVRceHRV/OzZguvwc+6idEFW9eJxnOR7uUFYgFv
         c2uShftAksII3OCUVTujcLJDdJ12GOCXgEmyHLG9tIcNtFp91iudxm5sQTdqWNnoNASW
         1KVrkLaEWSPI1PJEBLpC/J/ecAHcYcmaN/n5tSc49O2fnSNmeq7rGH5R9v03IFw6gUVe
         GObSbiywWHowzJ8zdCdxOg2UlwfwIa7x9RFQunBpvPFofJ/G6c/u/HEKjR18qqkSqJ0B
         5WAni6azPkihvbpCdUgrk6rgytfjgwQUDx4T82qOStNTlSeRfGDrBgY3cKnDJAhEGSxq
         M+aA==
X-Forwarded-Encrypted: i=1; AL+hErHGnIhF4dDAAmXsapDfh/h10qQ/s2/MBh+y3XRSlDF3gy/FDgpXCN7kzOK2hIEs7yq/4vFcZzkp0Q==@kvack.org
X-Gm-Message-State: AB4q+uHhRM8T5sDi+x9nMgJQ9z7olKzGSN38ffKoCiENtLV3/Iuu0eSc
	Jtk4bB5rb2JXQYkYh9tquXU7W2xVXfdY1T62Pr31eAIKtCQMpNooqEIeXh1VF6o5Dm8lsQBP0gd
	NIIQTKw==
X-Received: from dlbvg26.prod.google.com ([2002:a05:7022:7f1a:b0:1b2:43f5:b296])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:54:10b0:1b7:7637:2543
 with SMTP id a92af1059eb24-1bc038f16e5mr2528147c88.4.1797526147023; Thu, 17
 Dec 2026 08:49:07 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:53 -0800
In-Reply-To: <20261217164853.3671152-1-surenb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217164853.3671152-1-surenb@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217164853.3671152-3-surenb@google.com>
Subject: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling is supported
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: maor37zq6xrcqs9ztmypiwqctm9yf8ts
X-Rspamd-Queue-Id: 7C08C2000F
X-HE-Tag: 1797526148-334060
X-HE-Meta: U2FsdGVkX181IcTuQ7J1h7hfFjJACYWA6wEhUO9s3W1xGzW7zsuStI6OvH8yBJI1yej9iaMOE98qDFz+jq0nBcJ4MTsGz8HYTWlXIwC6/TPz8BrgJPH2ojAw9hckQmQ4L/1isRtUGt/plXUA/3dZDFtC9wud6MP77bv3PardIECAkjv3Zkni+0kDqnDBej8JbudTSYJNWFec7nUAIxv1lzTMo1t1kPUFYq5VYF/5OsAKqpT3uJ/T5TBCDDssOPXNLQQGH/PPl1p8Bj2FCTdTqBNgP/Hl0pWuCnyCvXlXH7g7OVbDxukc5s26zTKRk7sk0jPXJu7ASKRB7rqp4GHGLneSlKxhnepMS3rnX36nCTOcZEfgJYyrlP79+26a7IhllypKi24Ua9BdrJfaco0ytaYFE0ksrHKCpuQsTpta1JuiEUunLyqYji1F74INT18W4wik8tto43+ZmUCq8QcJKyIdu83oOmcAGTtcLAHybucWzG9RxOKSFTSacaGQSc9I4Ws+CeyOfev2zxbe16/ivUrIgdcyKJTgrxFLp8/Abe2HDxLljS7RbHzQzDvdx0Lakvb8BAt5IEj+7n9UPCwtZJHygv/kk21/RN/1zKQS18bhNxvp2SkwI256ZiqqGP7W1UXc53qKHxZ3O5hY22EUkAXrGHdA3ok3MFN2HuuYwfvfDFGDMCXfqP3PCJ2GsGs4fZywbia0z/3jDq5xiRhEcrXO56duHCj8sY8IxBiSOlFa7pzw0djxvhO80sR7vxYhx4K3G2U8Sl/cjNbtCGDcPERwTKY9lRGu4qC1zr0R/o/SyM86BJINpeImZOoaKuOdNnnsVTgfc9rnX4OXLT7YcFjiR6crpEyKD5UDSolNzmDxYTgcN5sNiIUO9iF1ajURV1M6V7puUg/Yr9/RjWfYcFGgZxYohgv0FfxdVdwOY65f+NI911+laIOam2indZYF49o+juzQNF29ke99XXw
 7wW+ANlW
 LhNHaADq7BS3ll9pp3ejA8J0+Dbrny6/txYlZULnwl/GK0PBnZ5rJVipiXT6MhrLqqmXUZBLiclmdkviD1HxjAJst2asU2kDFsnt/O5LduPoGS/J/hG3OYjQYP9RiUGA8uycuWm4NuoGP+Fi8MfSbDcnK1DS7WE2axLE4OU3MY3b+9LRJk5oAK9ZGipB9YKSdy2oQuiURL4F0OG+z2PdDKys4VuiL4jc7o6gTzrUcTzs6f3QLjPNc8rMMvYoiC7efEDo90dG3VBRKMyMZxauSgSzzCrI/nBQv7XmvZ3ntd/nQqCeGkkqeX5zJwCRxXfTP6srtlv7xbchmuybIdmNVCR1eUlHd1Lxdzv9zvzcdPHX8ajLcVCO+BgU3HYBi88wJcei4FYIjUu4BgqKRASqmE8AdnUHOiN1Ui9K2B7x19X3HJnZOHPnRws69+y1qRq+Hg0kbPkB2wqRI3RWiNb3DI/GeJ0//60rwtB7wGgF4aOugHWuiKSiZ6iEpvsv6C5a1B9Po0cufKtain9mGnupyWR/BfOYREKMb6Xiye5xyYc8YDtz0TzsfulMeQvdEj0uCs6gSj8u3nSuDYKgJ5lZOTSNjtMk28Co1bLuzTGxvXUrO952bwx0Q2iCsu469Sv8Am+cFlY9lTWocxO9vYO7llNgjyf02qIHzk2D6CVEnkwkM0l4llBzN3HbolaIWo0A0hd69Cnne7Tgi7/nV0vOIC3piOwtxOmnNCQ5RViMvNmGJWsNa4Y7iH2hTm8PmOUrJqBHMlfmD6+JPq5NPoMrs2xq/SMEHaLIxlOHex7435IM55lMywVyOQ8m1bm0jlx0XOAdZl0f+BwfKQhQ7r0WPoJJDww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
enabled, so every percpu chunk gets an obj_exts vector even when memory
allocation profiling cannot be used at runtime. This includes:
- when it was disabled with sysctl.vm.mem_profiling=never;
- when it is not enabled by default and was not requested on the kernel
  command line;
- when it was shut down due to an initialization failure.

If kmem accounting is disabled as well, this vector is never used and
its memory is wasted.

Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
instead of the compile-time check. The early parameter is parsed before
the first chunk is allocated with pcpu_alloc_chunk(), and support can't
be turned back on after boot, so profiling can never get enabled for a
chunk that was allocated without obj_exts. If support is shut down later,
chunks allocated afterwards have no obj_exts, which percpu allocation
and free hooks already handle by checking chunk->obj_exts.

Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 mm/percpu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/percpu.c b/mm/percpu.c
index 3a42265a79bf..60439d34040a 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -68,6 +68,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/alloc_tag.h>
 #include <linux/bitmap.h>
 #include <linux/cpumask.h>
 #include <linux/memblock.h>
@@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
 #ifdef NEED_PCPUOBJ_EXT
 static inline bool need_pcpuobj_ext(void)
 {
-	if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
+	if (!mem_alloc_profiling_permanently_disabled())
 		return true;
 	if (!mem_cgroup_kmem_disabled())
 		return true;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


