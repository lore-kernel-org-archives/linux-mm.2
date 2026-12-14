Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE8E4606A682
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 04:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rpy9D8bi
Received: by kanga.kvack.org (Postfix)
	id BC5676B05B4; Sun, 13 Dec 2026 23:19:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6FBF6B05B5; Sun, 13 Dec 2026 23:19:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A84AB6B05B6; Sun, 13 Dec 2026 23:19:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 16A936B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:19:34 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5DFE98024A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:34 +0000 (UTC)
X-FDA: 85541284668.07.B33D937
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 98D42140006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:32 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rpy9D8bi;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797221972;
	b=SRHZFfXT10CT1u4MRNL8YCUoPuM58i+kx4AAOYw76nbafshBbdYwnLAkQqYpj/8Hq0isHl
	bBd7dncaNP4lsUNTp0oJYMf0ZzGB3gWuGK2WnHJodrE5jazlVaeNHfHVRo+zYDdwzxjEn6
	gEqr5xP0rzWXqIHod23EDI5oSR6C9M4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797221972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A8aw+edrewsj8FCGj+yytUABreRiH4ZbA43m3SKsqn4=;
	b=Q73u+SIsqQIhqdHRXuZ1hHhaKR5rocAbR3wnDJKpee/90rCcIH9sYQi+gpFaFbB8E0nxHz
	q5Z3LF8yPrXNbnifqEuUO45UzhAnmVsIeHx1bMwA0EsZxVhx3MISjb4yRucs7NyzTqWZSv
	Y0T6VR/jwJ/OjJcynt59nzpmRIwmiUs=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rpy9D8bi;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1793461273;
	Mon, 14 Dec 2026 04:19:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B991D1F01567;
	Mon, 14 Dec 2026 04:19:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797221971;
	bh=A8aw+edrewsj8FCGj+yytUABreRiH4ZbA43m3SKsqn4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Rpy9D8bibSA/atcepCqsBheiYPC339RvxnQ0nLYLwPMTRWs8Q974qd0gX8ds9uEpn
	 zKzoX2QycQIAfEJSnwGU4b4TJ7Ppcb21KEC7a3qvdzRpc5qnzFNOV7zlSR+w8Y1qip
	 VLV+2RmTLYemVzeUxxyASb7GMCw8jU9xbHhRxuzEbljfIOyEnJvT9FpiIGFYfnc7Ap
	 mmSbJZP1OGjMlbYvyTnKODsKei/COYhgCTjDhF1PzWPENzfGzT0KZV2dN/gP08Nek0
	 Ix1BUP/6sVUWfmohHllrSqelshdWE6tI1zm50VP3K7Is5DkSOhIpf81LDNL2tp+sDt
	 ffOkBMNsREFiA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/7] liveupdate: Make failed retrieves
 distinguishable from dropped files
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 kexec@lists.infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>, 
 sashiko-bot@kernel.org, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
 <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
Date: Sun, 13 Dec 2026 23:19:28 -0500
Message-Id: <179722196802.970686.8301377917650347244.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2739; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=hgfFNF6ewE6wZ7tVDGsSGOc+jWLiWze4BO8MOSjoggw=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH25RnaxkZb9ZjD0jOjE2Adluh+3ainvBoK+lP
 eLUaaInb92JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9uUQAKCRC7dyhM23N6
 3numD/4xEh30U/9e2JRHe4yzRtBw4dIn2eApP2UprOtpIozsGHDxoD54MDrecDWPlHW7Kayvy65
 b/GBkfonq9k3+W99jfQDBRKooh823Hqqs9K7TCPH5V1i7oWzg4rxL01ze3usIDkq1jZrSYMFKHI
 Rp6QflWbKzNR+hzTsL4f75ZEembrMI6/GyohUR9mZk6QMSl9MruRTqXmw1aiFktegI2Pe9dIYwc
 Yrd18g1YvsiAQEiqq6n2hppywa13xQYZjsyjndouO0h6bW3IGnrecsapcSnJXgTcPs/bByyDoje
 de2gogkRMtOa2xyLKBM6hduSBNtZpJaJVuh1QZ1WWZSBGRpC1SzoimYXxMLfURsakpTbClgEpMr
 9YFV6n9mTVImAYp4I2TGxpsETE4bUVhgGANIWPLMEiqnXS3WcXkJQh1pGaqDcxjXxoHaE5sHfXK
 7VNyA2KQgRap1RTAas5fvBOiQZ8284G86JkyyctrNz07jHMI17VovRTJMoQfpyaFbaZ95P9Sh+N
 h+toBiLo8iK8V0Hxkr01RqHfOTzPcgnO9emJeIgUJqiT3HeJzopk4JqwLiYJcalM7mAMWmdK785
 TYgvIco7IY+fSnYKd6lAyWyfGm+nXrbtJcZQ0P8WwPeAGHcDBnQslXXU8qxlyKaN3ozd1/018UZ
 g0mAMuLRZhaP4gA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: cfqywcujndr9smwpdci16h9obo619tot
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 98D42140006
X-Rspamd-Server: rspam01
X-HE-Tag: 1797221972-351639
X-HE-Meta: U2FsdGVkX19R9WKWpm1PxGkrIQTEWcFRiBSeQxMFSN6FYY4ZQqx+5bHGOasDzn2gKNhORPchum2Eb74Ky1IramqTWKIl9Jl1lUNVvqEb/2qSLQAW9e/1gAzmXU+B3aq7P1F8BZM0Cad0zoFCeo5ERXUMXjW95O5bzs2iXgH9OfsaSDMfwSLQKaIhStIH3L+eV4XPXh0DGLyNKyMDNlNRkENDVwjjCdCWQyerOhgU1az9bhVi4+3MQcpUQim+IjXs86AkI0NwRB2Pc2K4F/8V4Ld5WDXIKW98udSkcJHzH30bjacaSkE4qgP5BkgONB//sVpjnZWpPNwWvsXQVgget75me3/uDapoumhI90xMw3zlbJ9B0N6oCzsQpqhfbm9nHUPqhdahbOOFWDSG7Z3gSA7dp58jj85Ve4tUBGWmgBX6OG7KJaN5mcMh2DR2vZvMWLfRyYt4wByZZxQIOk0kIraN4QKxUsnHGue1YVimgPnLlFLyDF0BAcWCDU/PekrtK+a5bJS1EPNlPGRVR4r8KdkCqgXcdY7rGpeMyJ3OYmPTs8N0CJnejFrRz22oI5sn4Xcd+SjvoQsoLUqQLuScZKNTAYOfrYRq7b4uJhS1bg5l2B9Ddu1uUKIlnJuBUknNZoiHRD5CR2NqKLEP6ANxTn7LVCCCF/rxL3tppDM7CgZlQAmtdl/f7X6QRpjRS+iEtPAuqjzhB55MsGtH8LROmjHBNJIV6E549QUBQjjm6Wx8HERQC5GbRXHjyCB5Mau9ILdRrIBUMFC6dFOngljU74dx0BcuBNE4KjSWOoZRk8ELku9+KnDtARKISHA+BO7UqesLVrwywDbmImqeK1Gn+vkrLgif5XizqphpPZO4lretrdXagZypZrGTcMeVRO0YWUDRlw5gEUxwg89RrUJ+k2njkAN/TeEBDfI0UDgM4JAjIl612atRTPhpwRpn+MVt5VAbkcONKyjvpDuIvjs
 TMlpoGf4
 JAGlKixgK2KznRvL+t49vt0PNzofaOf8L67iRq9Qj8/PJY8ryN27J/CZMFNH7UMjcXcjgHHe8QgbH0wKQK9+LsBM/7zVnhcb3aY7Zs5uNQ8xXWswhDMjNqQqFA9dBPErepIGInB3Ezg/wg2XaWXHbsH65F/3gm6B2pc9w4GgJubt2c3rXEaix7q5in7ntKZiLxtRpa/bPKVX9jJyWljdITXq9iej9lnxYaf8kUS4i/eQ9HDP0/cWLs6oYJ56K5W/8Ion+lVVTV7UMxKLb7UjiwZC/ZBgw2ZXAhQBstRiQPUZqARV8BZVo4w+LgIB6fbzemPkupGMXleYBiFvsUS+6+Ywz9J7/SPnOjT0ndnQlnYn3NxWkWAthhn6SFS+5qAy+ALhUMpMtnzmgXOlzTIpmt8N2s3z2j5TrBB0aQw8NoO5UfWLBQ2hHsbFXNe+67s5FtUnXf/dwMVBkE14bpFXd+7tunqCntF8HqdAFBdU2fJ2JKst4ZaYYdOKwDQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail.
> 
> We need it to stop if the new kernel can't give back state that a VMM or
> service handed over. We also want to track files that userspace never
> asks for.
> 
> Today the process that tries a retrieve sees its error, but a fleet
> collector can't see that error or tell whether a session went unclaimed.
> Opening /dev/liveupdate to check would itself trigger deserialisation on
> the first open and can get in the way of the real restorer because the
> device is exclusive-open. The collector polls procfs and sysfs, so it
> needs a result it can read after the event.
> 
> Let's expose the incoming deserialisation state and aggregate session
> and file counts under /sys/class/misc/liveupdate/incoming/. A collector
> can stop the rollout on state=failed or files_failed > 0, and track
> files that were dropped or are still held. The session owner already
> knows which VM or service it belongs to, so there is no need to expose
> session names.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../ABI/testing/sysfs-class-misc-liveupdate   | 44 ++++++++++++++++
>  Documentation/userspace-api/liveupdate.rst    |  7 +++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/luo_core.c                  | 50 +++++++++++++++++++
>  kernel/liveupdate/luo_file.c                  | 16 +++++-
>  kernel/liveupdate/luo_internal.h              | 34 +++++++++++++
>  kernel/liveupdate/luo_session.c               |  6 +++
>  7 files changed, 156 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-class-misc-liveupdate
>
> diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
> new file mode 100644
> index 000000000000..25e3b49d7aeb
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
> @@ -0,0 +1,44 @@
> +What:		/sys/class/misc/liveupdate/incoming/

I would also prefer /sys/kernel/liveupdate/

> +Date:		Nov 2026
> +Contact:	kexec@lists.infradead.org
> +Description:
> +		Incoming Live Update Orchestrator (LUO) state and counters.
> +		Present when live update is enabled. Each attribute is read
> +		independently.
> +Users:		system monitoring
> +
> +What:		/sys/class/misc/liveupdate/incoming/state
> +Date:		Nov 2026
> +Contact:	kexec@lists.infradead.org

When you send the new version addressing Mike's comments, please also
use the new live update mailing list: liveupdate@lists.linux.dev.

-- 
Pasha


