Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0D90606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HUp4phcV
Received: by kanga.kvack.org (Postfix)
	id CC4806B05C0; Sun, 29 Nov 2026 14:02:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4E1F6B05C3; Sun, 29 Nov 2026 14:02:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACC566B05C0; Sun, 29 Nov 2026 14:02:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 855A76B05C0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:02:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DDBA41A0531
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:04 +0000 (UTC)
X-FDA: 85489076568.06.302B48F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5114514000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:02:03 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HUp4phcV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795978923;
	b=INyiuUsZaZkIhILCqtJdsfzyVfPyGhmrUUn/EpGY/4h48UJ/tXcaz8deDwPu51jmxb5Dgc
	KXjB7SoXZKgIFTFACMa+CCGmKWyDScyluTt7lIWdMirO/SvCY+ZlwpJS8NApHi3xS7Y+iI
	pIA31Rjj2ABA0s7Hk1ez8UiuNklJ7Hw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795978923;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gDH+FD14O5Jqqs3e5dRTUJfRO626XlTlrG4ayI3VIuY=;
	b=WDDSclDeNGOtXxdrjKBjEdCryz8QUrFW7/3xjd1lBHKumlQuM/4Dj6lQfzD2QySLIiFHQn
	ubzmczYJYAl5TaL6UB2lqcAEWXH9XuXOneRmt+z6FSgPLIfR2/Cw1Jbg3U5aP4n89I6zmw
	z7JMun5TaoGM1QJTW80gf4LgNoOm6/0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HUp4phcV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7E5061883;
	Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0B21F000C1;
	Sun, 29 Nov 2026 19:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978922;
	bh=gDH+FD14O5Jqqs3e5dRTUJfRO626XlTlrG4ayI3VIuY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HUp4phcVnpSX0jWOazBo4jLgbh6x39hNz5rhpk/YmwzWtCC2275p7+oCac/MIpLVx
	 3lKfL0CHn62NVTYFHfJqEXYxmvCJZWIHG6koswZYElr2XlQ8+JcoA4tymCIB3iJFB2
	 ZQTibFUgWwXWZFByZxHlh+KL7aJ7PI7+y11s7h91x7zJr/a6bDXcxpGAiTcFj4Dyph
	 rIoC6dTjswLTAgqpaqbYCmWvfj0dQKxcHXx3On6Y82yBoSCxUNKwBg1qTAdPI3OMUe
	 +GMP62IukU7VWRPCFU+P/rqQjS/zsENx9ZINxsUxN2hSCTEYg3aGt0q7iU2vJ1lMkt
	 J0ZV+adc1XYaw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>
Subject: [PATCH 2/4] mm/damon/sysfs: use damon_sysfs_cmd_names in state_store()
Date: Sun, 29 Nov 2026 11:01:49 -0800
Message-ID: <20261129190152.89889-3-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129190152.89889-1-sj@kernel.org>
References: <20261129190152.89889-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ssunwp1m3ka7j8xc5g9twcipehkxgcf5
X-Rspamd-Queue-Id: 5114514000C
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795978923-814657
X-HE-Meta: U2FsdGVkX19KxKHl6nkJ7ZXwHNSCHW9X+xsiW3anS2DRCqPwPeVaraxsgGSjpWRPyBbMCkn1fyx4cJS1RayQicVnxbFsvRoR3exBNqtBrHNf0fyGRQegTqF+nV4Z4XzCU3eO3PCIPmTnj1i666UvWlNJ1mnP4uK7msRMUX2ZXDnN9QTL2nauBtV40PEJ2JIo5+eMXZm8n9GjSx+Gqi2yfEeMDY76OFhdiBkWOScMR8iqMSZKAo8HmSwRIGhMVyR7e/4CB+CdkQ9JWe00zAe3AF8okUaORYQ+ZjuWjbmes31Sjr/Mgc1xTWAOQ5UwieGPvUidXi8Nk+fNihMfrySBnZbZ+GsB0a/dOzOfx3tD+dpIKmNqLhXFHkJS0NMXgLG4k44GXT+uythk4QZXTzRhX6g3SvbsmAvh8AjmLUYBb1/1Y0YeGOVvvImVdp3r1BH8WaBRn79A31n4uEF1oJl0A9NPsDNBcnBD8/65T7wgeJAYAdvYxNNGld3Iyp9gi11yeIdJZFFPg9PxRWCUm6TKKsUHXnZ3PKN50QgM5qM696iol7+jJDxRhgPA5Ujy5Y0WaZYIsTF+uWQW/H8u8vN3v/k2MVFL5q61kopmWK5JQlf6bQStGYOOLtfpJFcC1wk/uj1ChBScTRrIJ4COZY0KTqKEGfxQ1g95V7ATyEm8Av7fT+QdoHExoyjtusMMnLcBw9VGBDQ8yc9azylRnb6JVGE55fVmVunBRiAsUWBx5pe/szuGN2YRmUtb+m0juqVmtGNZatQCXjnHoRNmAcSTPGzHyzk6OmtYL/t2gdUwp5DN9Rdi2Wq7J+MQk5XSt+GHMz3Fnulk9UsDpskql/z0H872JH9Ee7fPpncZ65tFb8QsgwWvWd7GQkkDMi94xG7aDe56+XoOzE0NHu/s+AXFd5q6eVIHmLuegstvL4G8Yp5K+EzXeRYthZ5NwmbwTxSf3pq+/bD+D0ONMe05hmf
 L192eCUu
 0i7ORSlPDyNEIh4sS+WDUTc7V6WSZJAUQpX2bDD1CA5LLlCC0wi1DHlQsU1hRI62ssEvTjVoLAsmfijTg+8UwU4zZuDXrtyFVsQm0CcUsUwhXhXwRgYmBoPmZAsqB+RRuzhl9sFUUvnDkHVJYqIuOvlXa9MaYx8v9HTblZxq6LJv2Nt7iqQK1ljtQ9Q5HR7xdvwkygwQpsCR2Npq59cGy0SPHF8YVCjuUFp2ieu8pmC+JY6tsgX0QBsTwcWR2t24FXwxIJ5+j+x9oalezZXQkX8iPWrfDQU3Rt/XhCIA+pPlM7FSq/yJKL3IL+hrROgP2Vv5Z88QUJsQhNrHOVGgnr6I7EwgJ8XPsY8ylOcC4iSq6JFJ/tl+J+6ocW4jVqulZJfnL+Uw4H+/z67AN1bkyl5JfYhXqK9nFNB+T1NIMzX0qiicaVqK2OJ8lKNHriDA3QRGMUTsQ9TS6P0kdg0l+XzLZqA+J0BYVd2vx8fT0y698YvDb5uh4nKmIUiM1xxY3GCfb4uWfbREQowM7m2eC2XsQVUy7iWtcnCh4PoqQyB5rWep9SQMNQ7udDk6dx9kVLYaSVylYgjXjWghVtLxeZncM8IY/HLeyuT0Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update kdamond state file write handling function to use
damon_sysfs_cmd_names instead of damon_sysfs_cmd_strs.

Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/damon/sysfs.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
index c76063b703a4..e0ddf4ed5dbb 100644
--- a/mm/damon/sysfs.c
+++ b/mm/damon/sysfs.c
@@ -2848,14 +2848,17 @@ static ssize_t state_store(struct kobject *kobj, struct kobj_attribute *attr,
 {
 	struct damon_sysfs_kdamond *kdamond = container_of(kobj,
 			struct damon_sysfs_kdamond, kobj);
-	enum damon_sysfs_cmd cmd;
 	ssize_t ret = -EINVAL;
+	int i;
 
 	if (!mutex_trylock(&damon_sysfs_lock))
 		return -EBUSY;
-	for (cmd = 0; cmd < NR_DAMON_SYSFS_CMDS; cmd++) {
-		if (sysfs_streq(buf, damon_sysfs_cmd_strs[cmd])) {
-			ret = damon_sysfs_handle_cmd(cmd, kdamond);
+	for (i = 0; i < ARRAY_SIZE(damon_sysfs_cmd_names); i++) {
+		const struct damon_sysfs_cmd_name *cmd_name;
+
+		cmd_name = &damon_sysfs_cmd_names[i];
+		if (sysfs_streq(buf, cmd_name->name)) {
+			ret = damon_sysfs_handle_cmd(cmd_name->cmd, kdamond);
 			break;
 		}
 	}
-- 
2.47.3

