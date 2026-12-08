Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2141F606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxAl5YBp
Received: by kanga.kvack.org (Postfix)
	id 40BFF6B05B5; Tue,  8 Dec 2026 16:28:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BC4A6B05B7; Tue,  8 Dec 2026 16:28:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2D2556B05B8; Tue,  8 Dec 2026 16:28:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0680C6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:28:23 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 774E11601D9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:23 +0000 (UTC)
X-FDA: 85522104486.17.9EAFD9C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5FE3D40012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:28:21 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WxAl5YBp;
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796765301;
	b=6Q/qrrPAg15NxT4vLWdzXKiIFRh9/drecKawBRjycfyp+EfkYNv0PVucWL34hjEme92VpE
	xMiNQozXX7P+5zKNuSprvScEzF5Vzgc0zzeHxYP0AJzlBf3dWMa4C/oDHcKB/j3O+Gu/dA
	8FXejZdw4zoLnD47PC1InHZkmBP8uDY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796765301;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6e2D41TgB4ZEPtf/aGVnjw/uf5iPjtKcdylqxsVam70=;
	b=j+UCOm1ykYfms87eR/x6vT5/isHcWfjufbs4zQ60fpgK81/aMuwpdHxCt3+4lyn2LIyoOX
	XOosUYPv9SEJsxF/KSdkN+8TH5x/PNb8OyWMYV+D7uXW3Kn0c62M1NY76Qjk4/aiP3F3Xs
	YafNveeAGQvzPsGY+P0NicmTPkiJyJY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WxAl5YBp;
	spf=pass (imf27.hostedemail.com: domain of mason@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=mason@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8C4C457EC;
	Tue,  8 Dec 2026 21:28:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BAD91F00A06;
	Tue,  8 Dec 2026 21:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765300;
	bh=6e2D41TgB4ZEPtf/aGVnjw/uf5iPjtKcdylqxsVam70=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=WxAl5YBpjXGJMkYm9eCOTJX1tfx3DNGUtP+dLJrIikiolGMogsR55TG6fYCIf7Nfs
	 qTfK+C4Dqq9XZ3QQA8ckVfA8vzdwMiTnGNozWCrbtAcPhAYksqucZxiNKoaVgCpfLP
	 eWS4UR0i6+s+XU1rT1IbNgiVDzu8t2SIySvRz/RAaNxB5yJniUSvcY6F/sx8dZukvQ
	 /TNxfnrsAYZ4qxOM4n5UdGC56bKF5RBQay5lVkGMUHfeOQhrPOfypskVoliooJiDxR
	 fixTcrV8oFXcFUBbQ0Vhd+zSPnaKW0F9XWFnav44q4zgw/Dbgm6ErVfZyaUshQAPsc
	 P0AK4vaIjn4aQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id AB220780043;
	Tue,  8 Dec 2026 16:28:19 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 16:28:19 -0500
X-ME-Sender: <xms:c3YYa6skc5vvh9HKlsS1H2kQf8fgwyUaLAB_exzQpetf8ln_SrHNLw>
    <xme:c3YYa6QSK5bxHqloDgmfL87oS_CZP8BhOG_CytQ5P_1UechuBePRTbl6wj9k0lqid
    T_speA5m21p-slo4SxLq4yu4EFqp-8G3YIuTc9OC7gHEGJ66fxdeos>
X-ME-Proxy-Cause: dmFkZTE/iz5OJ5E3MjO4hyhU4avW30N0CXw57VdXhScMelOaPAdQdI6+JEcuIukBR0m46f
    MQim625Yjz7k5lPYu8NtQ2k6XKX4Ajvax6OjLbxHvPWQWOGnqp1jm80PzFJzGqRnm8j2tt
    I0DjM2jgjISggwZjU9BxMsfpuK6geqTgk3LUKbSDTRXPZM7vO4aEA4egSR2Xe2KrdKWQtl
    M4j5tOs1KzINV5noCVj3H01stGMGlRRs/71GSMeAIZyAT23pwY71EP6ywG0rO8YfVqx+iQ
    RnUOb4dgLRFmE3K5XsgqlLE2XR1Q2H0WmiXPSLOTTDIwrfXmkCPwj4QkRVIj5FYZr61pfG
    nYDOGN5rQh4qbjpZl79yUfoE74GAZGybam0z1mPUXic0urWjAJlc0GqTTWyWXAZLRIaUaY
    0P2uAFGt7qM1XXhooruIMNgLZliy+imTxu/QO6MEbhbReSykhldl/B65l4xSE4g5CzF229
    68K3+s/XfNSxHVaCtYinhvHqe+0Tadyb4iUwICKmlNfJqcJ2EomHSVbjN/wMbdS+gZU9gU
    k+FUOofIeqm25FgOQsAZAmlnCYrIxoEFgncAMH3PO4F1T2d297LJTxepjPXd5uRucW4Cir
    YLldYlIXzQ5LqGyVy2W5LvwzMyX1bxmGwdNI2/MN5DBSn4L7XaURDggKyteA
X-ME-Proxy: <xmx:c3YYaw6HRYNEPyJnysuYSuCV-2jFKRGXls9T5RxHO92gNMN-UzqwsQ>
    <xmx:c3YYayoeTEKhUvstQHEF12kvQPkEVMarUfhhv4MmsR-eVAs081oIsA>
    <xmx:c3YYa4XD_wX6-WZebJyw2j-dcU-UV3BPqXDRXll8gufAP58rkhlrGQ>
    <xmx:c3YYa9BTyjGuvRma4fllEbkDsecwvMrtc5BlOlmlVp1oYOqXJMmGQQ>
    <xmx:c3YYazTSBHnPC7pjlV1uFk1DCrCdSkqqkzShOS9VtmLa9-WtMWdnCIvS>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 521F2F60088; Tue,  8 Dec 2026 16:28:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A62GmMU3vmcs
Date: Tue, 08 Dec 2026 16:27:58 -0500
From: "Chris Mason" <mason@kernel.org>
To: brauner@kernel.org, oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 "Rik van Riel" <riel@surriel.com>, amd-gfx@lists.freedesktop.org,
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com,
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com,
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev,
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org,
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net,
 sched-ext@lists.linux.dev, linux-mm@kvack.org
Message-Id: <20261208195337.14861-2-mason@kernel.org>
In-Reply-To: <20261208195337.14861-1-mason@kernel.org>
References: <20261208195337.14861-1-mason@kernel.org>
Subject: [PATCH bpf-next v4 1/7] bpf: don't let the task iterator reach freed tasks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5FE3D40012
X-Rspam-User:
X-Stat-Signature: e8j664gp6yjw8ucrsi41uj3wcwihckae
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796765301-973628
X-HE-Meta: U2FsdGVkX1/fmbamo93dn8EYKPQiQK094xDF0TIIS44YITq48bmLGM95RwUWRv2ds3QpSQr3THklWmNBV7UAX7FZGRgwcv0RQUDaNPuQiwkBCaPfq1CNzv/URPx578wjCJmTo17psq+s1iYvXZUzps+aYriEdBlZmZudpzdFqJsDfw9zhms72bVxgOAUIL+OWP+Xab6ZuIYMs5ZNYjLZSQrfcniIDwl8jjrwJzwFURhI6MW2czMNa+GKgBLJl++FMXGnHxvUWxmcCzsUaBMb2HNGHhIh7VTtG42PTiSppobVJ4SQ0WVsyOLO9TvPOA8gu48GaKPi6siE2rRy3GrhF2fLSnmTkRYydVmx4xptDeXtGcOtkdQgNANg2/XZnjEizDB3t9OaJ7OAfq1Sp1Vus2+taWTjmOhgyPP/rziwKgC995HgELB26JFeAFNhul9FhL/pealMnW3X7nh8iYEZODq6Xw4KxDCIEbcY4YKEbi5Nghb8+sPhfOFpcGgztXzxb1LAU6NGWMK78bfdbPVOt88EAB6lfQnK1quomvOC1mbszg3YqrIP4cHWyDVGaHQ6ptAcTrWCSYQZlvtQ1KSns/Lp6Tjl9iDAksLftWQWl7rGC4pVzm2aeueZyYpXPtwHhgvYMdcNOB4oWoGMQhPnHeLKnxemjWYmTJ45VR3yErRG5QkEgp6P5ZDmqg4DizkeaiTy2ute+GQuLyXTbCRr4T4Fc30ccQrQs1Q0V9i54Jz9LzPqATS47Om0osVN31p/+bNDLJVWL6AGfbtmtbY5SHKeub9RvDtPRLknzk5XjhyhoZrrPoA/UXpxoNUUVME9WhrE9twg6bIc6NTBV39BRMMBtj5ykMWLnHS+RKkiK0WKPjH4EZf+0PmjnDtU7+OlftvsIx7xI0iOMDJ0YyW8t7FBbqg/doHpslkuVkByEHmMjObESyT20VBK32LvKtTovLJ7S+QiPl3dRs5pD/E
 cTJjOmbl
 Bull0v9VKHHkDdHd42INitSo1ndSCUM+QHTbawT3cV2qZyz/VnLpQ7MPuiFpp+yy3DEOfC4U60X81tTVtAoReIVVxPkMNcVdiwMAorETNDmy6CzBSAd6FZ94pitqT8V4AiA31gqCjFYDUdgYvcRHpzmQ94AKI12/7Jt09xM5kBUnNqgGKNzfgOLkoV0nwMA1/bLq/BOFu5hmbuDSk4DfFIs7eOvgsgDmhkmCL2HaCW0kEliOcS/PBek9+h3nd3KRej0kTs0IUEqSyD5VjM2BeeKICr7AsI3xwkUl3HbXkBPG8b//anAjkPxxeTfrZv6M3aMJhv+8674PdAVGhns/zKL6kBSbrK6Gx6qa5fc1U3Jh1TyfYsEV1NRx1mbY15dE6aa/jO6S97iTnAz9xNvobgSDGZ3e4L4nlQ3ji03CjBdsfVkEVIfG1BGubFPMxSy2axbhVQMQqLulIaa8nw36Y4omor1qN9S4xMv6gqqi+0cOGD3s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BPF's open-coded task iterator can cause a use-after-free if it starts
at a task that has been reaped.

bpf_iter_task_next() follows that task's thread_node. But nobody updates
it once the task is off the thread list, so the next thread may have
been freed. The same goes for a new task that isn't on the list yet: its
thread_node is a copy of the forking thread's.

The fix used here is to refuse such tasks. That includes init_task,
whose rcu_users is always 0.

Fixes: c68a78ffe2cb ("bpf: Introduce task open coded iterator kfuncs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 kernel/bpf/task_iter.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
index 4ee51743d5395..89661d74df92d 100644
--- a/kernel/bpf/task_iter.c
+++ b/kernel/bpf/task_iter.c
@@ -1161,6 +1161,9 @@ __bpf_kfunc int bpf_iter_task_new(struct bpf_iter_task *it,
 	case BPF_TASK_ITER_PROC_THREADS:
 		if (!task__nullable)
 			return -EINVAL;
+		/* The next thread of a reaped or half-forked task can already be freed. */
+		if (!pid_alive(task__nullable) || !refcount_read(&task__nullable->rcu_users))
+			return -ESRCH;
 		break;
 	default:
 		return -EINVAL;


