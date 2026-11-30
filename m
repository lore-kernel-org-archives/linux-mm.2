Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75BC8606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 06:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WpfN03M/
Received: by kanga.kvack.org (Postfix)
	id 241A76B05B0; Mon, 30 Nov 2026 01:38:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F2F46B05B1; Mon, 30 Nov 2026 01:38:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 107F86B05B2; Mon, 30 Nov 2026 01:38:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9BF856B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:38:04 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1AA4012082A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:38:04 +0000 (UTC)
X-FDA: 85490830488.10.C797120
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0768B20002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 06:38:01 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="WpfN03M/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.172 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796020682;
	b=bDlCB9HK/BJmoFU2A6a2RjMfH7iif+2P5kT8jsz8lzFUVjgVpJMK+kPWiSPYEt4/5V89bP
	Lr/y8eV2yaowdmxgwgD3J+wQxoZqA0liUa91Kx0wBg/bdsg8gK3ydTJLEzq+9IIEQRv9U4
	iXVHcPRms1r0IqRyZ2j3bXoofZXc79w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796020682;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=KtlKmd+Nb+QClUKjbFpd75qJCi2+iA4jWtz92WDKyIg=;
	b=psxzpg4zlqTSdiGBTwvot3u91NYlhR+7RxICVP+uDxV8HCKqGPbs7VIuIyfMsARqtg/VUv
	pgboo3SCLHwZLmC83z8zaJGpMpP18DgCAijzrYmQ28527gnRuqMUtXscKHamnIy8nrN/E9
	juvtD7yDDGEGHVSn0zUHJklwVTiX0CQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="WpfN03M/";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf31.hostedemail.com: domain of qiliang.yuan@linux.dev designates 95.215.58.172 as permitted sender) smtp.mailfrom=qiliang.yuan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=1+FVYB5+DU6fEC3lmCkDU2eS/DjfiIzUxM4MzWyH0xs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796020680; v=1; x=1796625480;
 b=WpfN03M/4HCDlurWIhk37GdSzx4dsIcGtcx+4iRUhJWayb+o1/4Z1z5dZVd7XalqG0K6j/qQ
 +SrZ5DTmoZ8GjhLwH2V0fcyd/+5WJXL9JCt+ty7AAwHx3P2BfI20Ta3zgzHvX0oWBf403wDYKVf
 QyHPPrAnrqtCHIjQeNW6B0ks=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7b79a2873375582a;
	Mon, 30 Nov 2026 06:38:00 +0000
X-Mizu-Trace-ID: 7b79a2873375582a
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 30 Nov 2026 01:37:51 -0500
Subject: [PATCH] mm/memory_hotplug: return early from try_online_node() for
 online nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-feat-memhp-try-online-node-v1-1-b65dd4a9af92@linux.dev>
X-B4-Tracking: v=1; b=H4sIAL4ZDWsC/x3MQQqDMBAF0KvIrDtgNETSq5QuxPzUAZ1IImIR7
 97Q5du8iwqyoNCzuSjjkCJJK8yjoWke9QOWUE1d2zlj+pYjxp1XrPPGe/5y0kUUrCmArfPe2zj
 01k5Ugy0jyvnPX+/7/gGIpTCtbAAAAA==
To: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0
X-Stat-Signature: ecue5w15qt75pxqhkppxdgjju1oe1c3h
X-Rspamd-Queue-Id: 0768B20002
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796020681-754571
X-HE-Meta: U2FsdGVkX1+VF2tKXC2QaPQIzWxI/k2LQyVEUmRRCcR0YAtT26Hlx1f+azMpgWEamxqUlTcST8A4Z8TBaasWgmXHkPewZWkDxjSRm2YKWIV/mwSxKhQICNvigf3KFFoiQWQnPihsh7bUz4ijt5pcPAgodehx1k+c8W3Pd4k44K9qDERC5YytHxOQmwbhToUa1Cc/XdSfJyMwgtFHlsQ0hAhE2NB0oUn8674b0t58dmC0lWqeVJiV4qjiAj7c/xzJAPdGzrJqrX10VYZo8bilU2G2pOIfa8hoXjcUj+Tl9MaH0zK4aqVdC0WGTFbXHf40q8eCS5VZhghR6x3FeMuqCc851njjTAg24Mt7NbrgJWm1LWelCbuvQpOaqL+/hf/jnpAKCm499YvdDg4j8pp7bknGExrO8eGPPANu4xvPJ4XmBhBLNCnG1C0Sn2VamajYfzPhs97R/w2/anfE/2UiM2l6wgOUN6z0yn6gJ7W/9sszSmuT0nj+vH0iIT78SEKrGSXQJX4DAN1/tJzHRNsOC30hDyxI61Bf5JNyVo/BOVVVaC0ON4oFt6BWoBGfHIjDPlCwsT8MOV9XyrpMwDzi3OEHXpoy6QVjSPTIfIMLP+j0l6wm0zGTLxWwibBsNW9rqY8/oI2ltiX2V9vZceNgq2MUdsz0lt3xXLxbtQVZ7Q234l6dyT1OPULyJlu8kn463M4ohu3w0Z6QWhpKTs7mUBg3GyDL2yUi2L/khSy3RjlDZJ0fNqgTYnW959xmVJehhlhWWadv2mHqbA/bz8b7WhEaDHB4hw++lmV/2ljlelTfBKt3l5OCpRsS6vQGWnaZJzuaHCu8+XQLGg/1HjC7uS/tXlRuRBLkW4gfRz0Z8wUIWr+OL6o0bU5qmFT65KcDBvtN0q4KikwOg1o1wJ7aE6yxuOp537IqeDngis6Yyei5CZOhOUmhGXk8+XZJObAmXo69PmXgQsQHAaxX0CU
 YdxD4ytl
 XuSGMr2oCQz4bc4yi5jINv/EyOOOzLTzB/V6AfZmNRyByx+3lAiV/xOkpfAX9dburH2XAgbPbY+Tc4owLUsH0rSoBI+3VPG5zXor9GCBFbD2cavN3Mz7GasQorZve4/JLM0pUtm8Nc983nIoVQ4XLND0WyGy47Kl7gba8+EDK4yNtou8WymKiLn0zZZhVjF7nLvG3OjV8PXCZ8cZvKM91UIZp3c37tZ2n9yB+N2IR5GBImsKeetkp1aSAIC6cycrINQqQchvmfyoetn6yJHaNA+FRsGOto+jl1UVSbiNHiidXrwrhM/dBKaUs5LEzoBngP9eCqjhMjBWCt1QCsiGR2x6nRJAjQTbsLY6gCWx+Nvvhx+cm0CJC6yw2Sj8Sv3qE8MxfOI7/alUAnbH1YKd7w/tRFSDvXRIscl3qHYwpS/lafom0Lj08tZFvk7VpzmdCmw8wlw8aoyKTPEvjkATbNqogY4+m0SV23RnF6jmnXf0EmjPMgMB79ZPz2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cpu_up() calls try_online_node() for the node of every CPU it brings up,
so that a CPU on a memoryless node that is not online yet gets its node
onlined first. try_online_node() takes mem_hotplug_lock for write with
mem_hotplug_begin() before it checks whether the node is online.

mem_hotplug_lock is a percpu rwsem, and taking it for write waits for an
RCU grace period unless another writer released it shortly before.
Bringing a CPU online through sysfs, as done when hot-adding vCPUs to a
VM, therefore waits for a grace period although the node of the CPU is
almost always online already.

Check node_online() before taking the lock. A node with present CPUs is
never offlined, see try_offline_node(), so the node of the CPU being
brought up cannot go offline concurrently.

Onlining CPUs of a 32-vCPU VM through sysfs, base and patched kernels
alternating over 4 rounds of 5 runs, median of the 20 runs and
interquartile range in parentheses; "single" onlines one CPU 0.3 s after
taking it offline, "16 in a row" onlines CPUs 16-31 back to back:

  case                 before (ms)           after (ms)   change
  single          24.8 (24.2-25.9)     16.7 (15.9-17.3)     -33%
  16 in a row  143.1 (139.8-147.2)  130.0 (127.3-133.7)      -9%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 mm/memory_hotplug.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
index 944ea6fd88562..eb50d6e0fe48d 100644
--- a/mm/memory_hotplug.c
+++ b/mm/memory_hotplug.c
@@ -1299,6 +1299,14 @@ int try_online_node(int nid)
 {
 	int ret;
 
+	/*
+	 * A node with present CPUs is never offlined, see try_offline_node().
+	 * Skip mem_hotplug_begin(), which waits for an RCU grace period, when
+	 * the node is already online.
+	 */
+	if (node_online(nid))
+		return 0;
+
 	mem_hotplug_begin();
 	ret =  __try_online_node(nid, true);
 	mem_hotplug_done();

---
base-commit: 2fffa854b7babdaf17e9722636015dacd205039f
change-id: 20261130-feat-memhp-try-online-node-469994f7344c

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>


