Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 376F8606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcnQ2cof
Received: by kanga.kvack.org (Postfix)
	id 9509C6B05B7; Mon,  7 Dec 2026 15:58:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D7586B05B9; Mon,  7 Dec 2026 15:58:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 755576B05BA; Mon,  7 Dec 2026 15:58:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C23E46B05B7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:58:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0F68A80AF0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:38 +0000 (UTC)
X-FDA: 85518400716.24.2D4895F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4069D100013
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:58:36 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mcnQ2cof;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796677116;
	b=2X94QZW+nvRxuKI4/UurThMSnDEw5ESq7GGHIiTsP6MXwm8RrFg3ggmVD//Am/BSgRvhue
	Vb542WTFfrAx4uVTUJggldD2ALDYdNX5oziz94X5YXnpfgpaizy4ZGMp7LKkc+0vNlwPgE
	+gJLzxu0nKCeJV6G0SX4aM0EP5afOLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796677116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MBVdLf2Y6hlaFrA0Z5RL8TydsxSmI7M5YNf312wp35k=;
	b=SwSYg5ojepQTj6Cl8WFP5ovnq7EEJc4lyN4KOUyp51ouGw5BNpuF65tvtQr90ATlBJfkHU
	aEIRP4hHPppGiUF5F5pV9H76WGRAVHCtlFVNBJ3FwPlIod7rt66CEs/B7gy9XJPVPENK1H
	sPoHiO/RwRhxnnbh597D4od2NaZdHkQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mcnQ2cof;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D687E62463;
	Mon,  7 Dec 2026 20:58:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443861F00A07;
	Mon,  7 Dec 2026 20:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677115;
	bh=MBVdLf2Y6hlaFrA0Z5RL8TydsxSmI7M5YNf312wp35k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mcnQ2cofF9oYsXP3lcowNAdPGV68aAh18zqSn/zz8K1lGnNBGIFDUh606lFZIP8ao
	 TPavDHrXBgvyk3053f/jEx5Lox/Nfi6hlu2WU61/vLa2IeFgiBqqR4mY4dp4UBRDJl
	 jMITvqgvmgktkxkSWNaAqMMSRv3juTKmkT8/enggNoAQO3lvWHeH0ZqXnnuMQWvIVt
	 ieM/xmhszJ92FH+GKsIn4cwT4TR6MpyfTh/veU1Qbax4b1J/H5kqro1VrXa/kr1rhP
	 lHM/nINPSL/zfnnisImccZ6mGV4WuVBZkwg9rpMUgacqkl2A1hVG6+5YqvT1RdBbK/
	 jYZtwoFCNZ0NA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:10 +0100
Subject: [PATCH RFC v2 05/21] perf: copy ioctl arguments without ctx->mutex
 held
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-exec-update_lock-v2-5-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4760; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ILtx8Ao0mHA7iu6wg5zTrZA9ixigdT4sjEyfjuMk448=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3CdXQQhg3eWc1zU4SOyGZSd3oUi9uZSj3Io
 rdlp/ZeFLqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdwgAKCRCOsFbVPuyx
 LfHjD/4+iB3c0kP10Ym2pA3qpCNL8o4NvGrZDl/z0pYccvCP8BNiXG2pRw+A012F5N4jO8nEW8y
 DQMWlszPD2najbBoinwHifuwBvuBAcGTugCGgsqhE9GFV5d6wA9yB6lCarVQrJdXILKX92VkQzY
 hdCqApbwNqIZlfWbXsLh5uVRRySfSQ29GQSeHU06aajvnywITytxkbii+LVgbI5Tyx3TnTLWpFU
 xr0f4zn4zQ1tqBByA1CupO1IPtzzbMr+mw5UoFer9raqB1C5zAx5UDFCNuXEuUy6RrVqXfAjYa9
 rwlBHZkldpeteti4G9RwR0b4/II+FOfzTG+asbCl+rYkLcSzTfaViie6VM3orZOapZ/cOv+ZgHo
 kpGlGMX0dIktyFH4dKIPkAoDsslysvLpvfCn1Yb0m/O4AzYdHD4Fv9xkZJZMbBRz1WNPo7spQL/
 9yoAum09hf7Abqp9+oqBj0yKzqxHERlXsXludcr4/EEifRw6icqqmPq1KtlDw2A/6B5n2K+W9X3
 h6mA5722B1z1Sr6HXNxSVrN2AVvStD5ppX14ZYTJHiJaacgTh5o29Tl+wk6LgWn8ggyHGNFX4/v
 8jb3X+sgkwE9XKFcK1LUyxfzkW9Vv+r+IWeEM1JX3IWHVXX+4eKj5wMCMP7hJVUcmZS9qzCgfcB
 ZQ1VmHDJuzQHzyA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Queue-Id: 4069D100013
X-Stat-Signature: 9jxdnxgo15387yne1jsjzie653gfifyf
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796677116-447207
X-HE-Meta: U2FsdGVkX1+gAI0PjoFilS1ynF4kr3GW/5xnDkOvEK3y6a7FAQuFz2ue1uijJtyUv/anxhrIoo/GHr6/0VQZy0mqZnr8ASJhthcjOhT2IL+nKFBy5zZVuXS2Yp2iZiVfOMCeB9SVbgZopkZiQZ9uZrt5SXk9JYJKmf45KljvXrYycRs58xBgPQjhreS+RgtLsK15nrKr+MaErVXrZOD+AcjubBoeRyiW4L0jS3XTI49x0vkfmx+BsibJHfeyZoim1HTUduezcj0FWEEeI/kxz7nt+/Pbu4UtxGBobVVmY1rSA5S8QA8iVFPMOEVR7cFnIJyY799Q93OK+Yvw2yM+YOwj8Y0rBNl9bsjdjFXSkromo7l0qWFUb7Q9dhT0z1hO/pHOHCpIIdFBeKi+vA43IJhIOMi82Jfe+oYn6NGr2MXVXlph761Xb2z5IuoJo4IjXdXkOzzi9j4YEEyacmFbswIehLMIDWtSrxSLkUjEVATAmocyneueZKK4TL6ym8TXASb26gERExe2pl9a7/+78lkao/DrF88YX1I5N1qYaI0oIfzxSpFWCjGuSHlI+JMR2GDanh8qZNom+5gy4LEjYZZmCJNTOc0zdf3FqY7WEMvD7wLDKQHiyWRazAQhd1RQ8Tan3Mb2qjYaWsr0imusM5ozWqvq3IHZRHOemSbFTR+UZsCrxNq3wEWNcY479mTyAsskGlDKKHJ6GLM+up0QTp1LjyAAzsqwBm6lGJwTJp0WV/svtetYuFhqZOHeo0CTm2qHBzX1XxfzwS9EmyV5zBWdiXUCLJ40+b87MsN9N++Jl7VOCbWXdijBZq78j3Gp5Gw8+g+jAXIWFLDI2KNTrnoagPDuG2du7yh0M3wLpTmsJd0307KJrOk1R6qsL+USGAZwXAOQpy1XtHIIkA3ibxID4S477uuirdzBeO0VXb6QsXeS80FkBauJ3dK+p3QRzryim8k306GQRIKb9MO
 aYdPICjb
 Mmm7u9HBeWCsEnoho6F1onGvXFntHRnGiMNHH6gNImrkZs5ETnaNx45Sk0ZGwckOhWl5Mpqd0dYO15lL7aFYTkKLgGBFwBvojgEgegxdM0qfqtTZaSuuJ5Ul1ROkM5S4bTPxK8aQ6qewnNSjCAvJPV/9ikgCX2Yo/UsZA+i7LrOV9xT5F6+ecf9L6KmhcppvWzF6QrfR4Z8TaYWXYy8Xk957XezVhKnTALTh/FfuncS+vfSZXIx0QXjF/2dZ3h2eMo+4UZ1O7q1nHLbiLvX6q2PytZ5F71MihICphaNkOHc4j2PSxKDk4NOpx47jt0Yc1F8cRUTbnY+m211r/YH9432GdyNRpr/RU5jth39GaVE/+BSuvXppoGufB6F1Y4NF+ynahnJ0E6lylJ/Qd1ARWwA9ec9PXSokNWKD6elsjwe84sJPoIT7IoZ40cPxCOJfvDDsNvs4am7WGDsAbjEh8VE8p8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

perf_ioctl() calls _perf_ioctl() with the mutex of the event's context
held and a number of commands access userspace from there:

- PERF_EVENT_IOC_PERIOD copies the period from userspace.

- PERF_EVENT_IOC_ID copies the id to userspace.

- PERF_EVENT_IOC_QUERY_BPF copies the query from userspace and the ids
  of the programs back.

- PERF_EVENT_IOC_MODIFY_ATTRIBUTES copies the attributes from userspace.

This is the same problem as for read(). If one of them faults the mutex
is held for as long as the fault takes and an exec of the task the event
counts for hangs with exec_update_lock held:

  locks held by perf-ioctl/217:
   #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360
  locks held by exec-task/216:
   #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
   #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40
  locks held by stat-reader/218:
   #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0xc5/0x1280
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x13b/0x2870

Copy what comes from userspace before the mutex is taken and what goes
to userspace after it has been dropped.

PERF_EVENT_IOC_QUERY_BPF doesn't need the mutex. The programs of a
tracepoint are protected by bpf_event_mutex. So call
perf_event_query_prog_array() before the mutex is taken.

Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/events/core.c | 62 +++++++++++++++++++++++++++++++---------------------
 1 file changed, 37 insertions(+), 25 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 68574a7ac68f..a44d00aa2b4b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6650,10 +6650,16 @@ static int __perf_event_set_bpf_prog(struct perf_event *event,
 				     struct bpf_prog *prog,
 				     u64 bpf_cookie);
 
+/*
+ * What perf_ioctl() gathers before it takes ctx->mutex and what it copies
+ * back once it dropped it.
+ */
 struct perf_ioctl_ctx {
 	unsigned int cmd;
 	unsigned long arg;
 	struct list_head filters;
+	u64 value;
+	struct perf_event_attr attr;
 };
 
 static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
@@ -6681,22 +6687,11 @@ static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
 		return _perf_event_refresh(event, arg);
 
 	case PERF_EVENT_IOC_PERIOD:
-	{
-		u64 value;
+		return _perf_event_period(event, ctx->value);
 
-		if (copy_from_user(&value, (u64 __user *)arg, sizeof(value)))
-			return -EFAULT;
-
-		return _perf_event_period(event, value);
-	}
 	case PERF_EVENT_IOC_ID:
-	{
-		u64 id = primary_event_id(event);
-
-		if (copy_to_user((void __user *)arg, &id, sizeof(id)))
-			return -EFAULT;
+		ctx->value = primary_event_id(event);
 		return 0;
-	}
 
 	case PERF_EVENT_IOC_SET_OUTPUT:
 	{
@@ -6745,19 +6740,9 @@ static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
 		return 0;
 	}
 
-	case PERF_EVENT_IOC_QUERY_BPF:
-		return perf_event_query_prog_array(event, (void __user *)arg);
-
-	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES: {
-		struct perf_event_attr new_attr;
-		int err = perf_copy_attr((struct perf_event_attr __user *)arg,
-					 &new_attr);
-
-		if (err)
-			return err;
+	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
+		return perf_event_modify_attr(event, &ctx->attr);
 
-		return perf_event_modify_attr(event,  &new_attr);
-	}
 	default:
 		return -ENOTTY;
 	}
@@ -6820,12 +6805,39 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 			return ret;
 	}
 
+	/*
+	 * A copy from or to userspace can sleep in a page fault. Don't hold
+	 * ctx->mutex for it.
+	 */
+	switch (cmd) {
+	case PERF_EVENT_IOC_PERIOD:
+		if (copy_from_user(&ic.value, (u64 __user *)arg,
+				   sizeof(ic.value)))
+			return -EFAULT;
+		break;
+
+	case PERF_EVENT_IOC_QUERY_BPF:
+		/* Looks at the tracepoint's programs under bpf_event_mutex. */
+		return perf_event_query_prog_array(event, (void __user *)arg);
+
+	case PERF_EVENT_IOC_MODIFY_ATTRIBUTES:
+		ret = perf_copy_attr((struct perf_event_attr __user *)arg,
+				     &ic.attr);
+		if (ret)
+			return ret;
+		break;
+	}
+
 	ctx = perf_event_ctx_lock(event);
 	ret = _perf_ioctl(event, &ic);
 	perf_event_ctx_unlock(event, ctx);
 
 	free_filters_list(&ic.filters);
 
+	if (!ret && cmd == PERF_EVENT_IOC_ID &&
+	    copy_to_user((void __user *)arg, &ic.value, sizeof(ic.value)))
+		return -EFAULT;
+
 	return ret;
 }
 

-- 
2.53.0


