Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A068606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 13:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6M7AJgY
Received: by kanga.kvack.org (Postfix)
	id 515F96B05B5; Sat,  5 Dec 2026 08:49:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C74A6B05BB; Sat,  5 Dec 2026 08:49:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38F096B05BC; Sat,  5 Dec 2026 08:49:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1DEFB6B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 08:49:09 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 94463C04FB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:49:08 +0000 (UTC)
X-FDA: 85510060776.25.235D982
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 10EED20007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:49:06 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n6M7AJgY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796478547;
	b=HAi4wlshgB8ecFORyMDlxhZbhiaR8JoJBClbhFRWGJYgvjC50hBsEBumgpxkUNOW3xk93R
	lqe2hseimLhpXoyyMGPmHsm82a6OXcPW0zNAw8cXY4+vOhBShxnLnfRO3pI8EbKrxjcg4W
	9SwNFgDBYn2L0MZlrYOV51V3RjbMvO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796478547;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fwt68Fyn9zIGgHZ2Ksd4VKdKhvXQk+SqpZtVljtjJ7o=;
	b=NE4vqpnRw5Kbbv/twJEvjb7YDAUIXuw5gODqMRQrvGsm+hGJ0AbvaIZoWE8N8bvSvm7ptn
	vmeAVyUCkBqQdtdxienQiB8WKsZigfvLeo/xJCidUgXDSyeebBXoUV8i+Ord8/w4ucKd40
	jE7JIw/qJBLjcusdTz5V1SIzyoiDYGk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n6M7AJgY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 9EEEF61133;
	Sat,  5 Dec 2026 13:49:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id A256D1F00A10;
	Sat,  5 Dec 2026 13:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478546;
	bh=Fwt68Fyn9zIGgHZ2Ksd4VKdKhvXQk+SqpZtVljtjJ7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n6M7AJgY7s5CBDRJUxbUuX/8MeK48LdZBruqqwfNn9bAycG7fKatWThLxt872IDjO
	 GiY2ntownyxUPde3UlQdxGhmKBEI2+pCPILslrJ43bNxUx0PlnoVAARRFPkamtBdE2
	 RJ/BeTBkeUGcNwlasegfEVrttI21wwo+0/soNar6k8KECY8zhCQXFz3HRkNAVOCBKD
	 d61erKbvaqBLid7KLiLEo2ZlPPUMeXQ/BIuKsZO4rBt88YfDjy14oKhYMUHMRQfRIp
	 vRt5ZtwNqKlVOQcp2JOJ0j/Ltp1qfN3hJ/NZlizulDapNeALrJ2p0Ovf6q4kI/tfSe
	 FDGnnlQal7QaQ==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	aleksa@amutable.com,
	alex@amutable.com,
	viro@zeniv.linux.org.uk,
	ast@kernel.org,
	akpm@linux-foundation.org,
	andrii@kernel.org,
	luto@amacapital.net,
	arnd@arndb.de,
	baolin.wang@linux.alibaba.com,
	bsegall@google.com,
	brauner@kernel.org,
	daniel@iogearbox.net,
	david@kernel.org,
	dhowells@redhat.com,
	dwmw2@infradead.org,
	dave@stgolabs.net,
	dietmar.eggemann@arm.com,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ebiggers@kernel.org,
	georgia.garcia@canonical.com,
	giuseppe@scrivano.org,
	gnoack@google.com,
	hughd@google.com,
	ihor.solodrai@linux.dev,
	mingo@redhat.com,
	jmorris@namei.org,
	jack@suse.cz,
	jgg@nvidia.com,
	jlayton@kernel.org,
	jolsa@kernel.org,
	john.johansen@canonical.com,
	corbet@lwn.net,
	josef@toxicpanda.com,
	juri.lelli@redhat.com,
	kees@kernel.org,
	kprateek.nayak@amd.com,
	kpsingh@kernel.org,
	memxor@gmail.com,
	lennart@poettering.net,
	liam@infradead.org,
	manfred@colorfullife.com,
	martin.lau@linux.dev,
	matt@bobrowski.net,
	mgorman@suse.de,
	mhocko@suse.com,
	mic@digikod.net,
	rppt@kernel.org,
	neal@gompa.dev,
	oleg@redhat.com,
	paul@paul-moore.com,
	ptikhomirov@virtuozzo.com,
	peterz@infradead.org,
	rdunlap@infradead.org,
	serge@hallyn.com,
	sergeh@kernel.org,
	skhan@linuxfoundation.org,
	song@kernel.org,
	stephen.smalley.work@gmail.com,
	rostedt@goodmis.org,
	vschneid@redhat.com,
	vincent.guittot@linaro.org,
	yonghong.song@linux.dev,
	zygmunt.krynicki@canonical.com
Subject: Re: [RFC PATCH v10 26/28] ioctl: Register the runfd ioctl range
Date: Sat,  5 Dec 2026 15:49:02 +0200
Message-ID: <20261205134902.1870224-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205032633.1702772-27-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org> <20261205032633.1702772-27-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 10EED20007
X-Stat-Signature: djh4t97b1cfx35pakcc9dcdax476mw1c
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796478546-288177
X-HE-Meta: U2FsdGVkX1/xkM8z2mpH1O4gnBEKP8WUDMbsP7lPlWr/xf3uXigRQBHjwsg/K5oxPnGeKOhPgoZSNmgVfd4a0kBE1Kbl2hvCaoS1yaY/j0cfNhTz016/8F8ywySIH98jWaf1Iua7WCBQVB3EFlxh7ZBIBYZtq8JPh6svPZQwizeRba7WWLk9RAJKOdXUquPC2fnjwlTWeMHKldGiwafQSKyOMe+F9fgBlCxdw+14S7b46R/jYgMhdVQdfcgXSmEt3GM+D4xLdmNv+GGGt5l9DiGum23K9Chk6bX/E2OWzX93Zh3tYmRatGpu1s4mCY3KdCS3XHcOvmz1XJ+dMF8jty/qesdGRuQQo6RCAbQ5qFYt0RkRwaoLyrMlFA1mCWjgATuM4qBt+BwgTVbDIVMSY55Qm2uQAbaKphVKO5yGSC+6k06phpueKiOtTX97WBRIL8w1uz/NmusCbKXZcOP6mwnK5YDStZvoL+zlhD+FfGV6uEM+Q4XtJwPfpbqQx+6eEMRBuhSu+Jddd5WjpZUHK1ILrlB68teM7UzWac5/vHV6otl1l4UJJVaEKAg4Af+aEZxVx58oG7cPIg4y4r33Rhvtra1Ap1bKha4zfE6g7e5z2VDPkDBetBy8AeEvOCCuGZ0r7I7WDQNiWHUpmrKrweoyRoGkvEtZYnDvGwgXiS/Gy0dpTTqVM/L3DMfMjM9yH5oN9o2+bqELlalDjfwxhEXeT6h/SHN8oK8Mh2A0LPVLx0OGeMk9+MTURAlCIhL4NlRF9iRxCytv2kQ6cwNPrEwH79yQPkgqC2FciBJletieZff2WmkI5B+/7Z0N9fqYBpCoCDDhtwPIejTvT5O24Q9hlbVpHXbvFkmQndyFBSs+fDtcKb1zdxV7yNdJhNkKksSB66Q7kGXBa0GPMDXTCcrwK5ufJGmJ4FmSq72sst8edlZbkQoKXLS1Cdodn+tDycEa9QKpSZJUKcPZbho
 6np+0AeS
 QHAQ7TlfpyJ2CPPpuGERDRB4bmEGFJ+O2TFCjYt5flYc0FyFb+tBJ/6fM89RVwqqDFp4aqa3LzhKqDhjPhzhX3VGanB0ZemyLfEitrAxlLzHmvu2Vv3oZSIqTytVuFuZ46UXDatnS49Une63uUI8PHljgR5FzrJGbmZXqSi6d6H1aEsKBxeTw/Az/izr3AyE4LMrZrgOYf22ga7e53roBwj6T+5mJJfxSCmBmErLUYAAtZxYxQAAvCQe22OP4+9VtSChwRntAQ7cizlYCn0EUGx7JSjr95Mult+swg+souMJNYzYf9Lm84IRZtgtth64yBHe/U6OTQPq1qD+cluRK+AAFLg5thxiKGecQ8iF0DmgSfuTkwkdrbI+PzbAcRdcBLTYlkIuOzqlAr3PMjIu3E9fhN6LLf0q5QhF895NxgEZeZkQyhtHyI+1bZq4lAKjl1riTJ+Qfxi7kSpzcxgJY0x7iUTkuOX5CkZqOHnfNYtpPcufiWq/6jZR69aORqfOtdcQwrczr5t7bnz21zJ4POxakOorauzSFpMO7QyyEK7ftO1g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documenta=
tion/userspace-api/ioctl/ioctl-number.rst
index ee1f8cd048c2..c82674453d79 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -385,7 +385,7 @@ Code  Seq#    Include File                             =
                Comments
 0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Mar=
vell CN10K DPI driver
 0xB8  all    uapi/linux/mshv.h                                         Mic=
rosoft Hyper-V /dev/mshv driver
                                                                        <ma=
ilto:linux-hyperv@vger.kernel.org>
-0xB9  00-0F  uapi/linux/runfd.h                                       runf=
d uAPI
+0xB9  00-0F  uapi/linux/runfd.h                                        run=
fd uAPI
 0xBA  00-0F  uapi/linux/liveupdate.h                                   Pas=
ha Tatashin
                                                                        <ma=
ilto:pasha.tatashin@soleen.com>
 0xC0  00-0F  linux/usb/iowarrior.h

