Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5C61606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqiXyRUX
Received: by kanga.kvack.org (Postfix)
	id 0587A6B05B9; Tue,  1 Dec 2026 04:25:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02FFB6B05BA; Tue,  1 Dec 2026 04:25:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EAF226B05BB; Tue,  1 Dec 2026 04:25:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CC7916B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:25:35 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6EFE080DB3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:25:35 +0000 (UTC)
X-FDA: 85494881430.10.C5AC355
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id B499C4000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:25:33 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lqiXyRUX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796117133;
	b=TPsD+rOJQA9gnEBjjlXdgtAp+KxnVfNZpNdHywe+gvi0SmIF6U25RK30ygy8k9+En49p3g
	OHL5sHN7KTBXpRhK0PFCpiTc/ExVu578IhGuzw2j6MsdRyKuJ+fd1KfqE/Ue6vk79yMILc
	1jlYti56+bueGvaK7qboiyiq3dBQlbA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796117133;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fUU/VEEbImswZjDL3WmJuMSP9sQl0MoNGbBzcEAgsIg=;
	b=L6l7i4fcDRE+ClreTCTxFzQjmCeIj2YZ/WgyGWtyHhPca6LliWBfbSf+QvI74l8eymPom/
	OYduw3B/ByFjki/l1wLI4Yt8rA1c2250a7eq87dE9R6H9lp6Qun9yLgtFWklMPIWKKwFis
	nA45UuNGQ8yA5epABiGMhdFipc3pSqg=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lqiXyRUX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F85B60D72;
	Tue,  1 Dec 2026 09:25:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334491F000C1;
	Tue,  1 Dec 2026 09:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117132;
	bh=fUU/VEEbImswZjDL3WmJuMSP9sQl0MoNGbBzcEAgsIg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lqiXyRUXglQ06FA+RZM9B5euk4zHgxucsujp9fYR0b0SmNQRsZjjIBbLjZ5lBySzT
	 sby+vCZts9GfwvRlCXNg3mYtjfTBgqlTAsGU9ACa+zL9qp+g/9QwXENQjkCWGDr81N
	 6o84190yCavXuKLlaAat2XgKd0GNvF7Naq9eXTiYkRItYL6Qs49Zvjl2ivxPkV/tbu
	 24QiNnvTUxt6o9QhMySZ5wDADoL7K+uUnxxQsY0/T8lf8wJsvKZHVtnq2mGgKSbkUR
	 Hhyqh/tW4nYBKyf1s31089hzGIU9wiGidfIp6WcNAWMkKWrkojI46LxSZJpggBi1Dt
	 BAzO608TAHTfA==
From: Christian Brauner <brauner@kernel.org>
To: hughd@google.com, david@kernel.org, akpm@linux-foundation.org, 
 Tao Cui <cui.tao@linux.dev>
Cc: linux-mm@kvack.org, baolin.wang@linux.alibaba.com, 
 andrealmeid@igalia.com, krisman@suse.de, linux-fsdevel@vger.kernel.org, 
 Tao Cui <cuitao@kylinos.cn>
In-Reply-To: <20261123051629.2547645-1-cui.tao@linux.dev>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
Subject: Re: [PATCH 0/2] tmpfs: fix casefold flag inheritance and document
 mount constraints
Message-Id: <20261201-monitor-teebeutel-blutplasma-14bf6afe26be@brauner>
Date: Tue, 01 Dec 2026 10:25:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-04696
X-Stat-Signature: 47cae4itckurckdwydrfddni4m63ehua
X-Rspam-User:
X-Rspamd-Queue-Id: B499C4000F
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796117133-557180
X-HE-Meta: U2FsdGVkX19idKyntkXs8JDLeRsK2pwgqDNS/4K2NHoHqg3UWjUlxgz6yMa+warLpSxH+mGjWRb+p6vAWpTxb2wYP6GFcSlIWcjKxOOSgAc2VWAODkPl4OSUxDJHBbbmW9oFWEZRRcGnVPwt9aYdA4jKpOLWVOUcuhynxAb4ChlJiI1cw3I4DgI/YPgOlmdRPp9J1Hba68/ZpXmMkswOfOVBspoRedkpk+azjLc1S7nfydkcPDgX+kFLfr0NlCCO5hFSIDlmIoQAfaSaWAeyoDxdyWK5tkW9jgeWI7niFTWR7HrE66TIknwTb6+N7p2flKhy5bYjUKT+oJ8b9VvDe7KPt4cPTKq9mhYmKpc7I16w9Cn4viLA0Yi2t3Gqey90hZY6wmJ7Ab6JO0icRWQn9x1HqGckTC2zbxSYSrV7hMmyBvilmDacQy/V3TxccH5dtOiNJi8qbWx+1T+n0YigSV3JP02ZbKgosxj16D117bgFC3AMoHsko2JFRJhuKMTjhl1gvUDz5X/rlpy51VkGEw2qwH6HsVlAwyHPm4C/0zfXxgSVyOQSVVJ/JGU1q8MymdEG89ONSvfXRvksnES9GO4+xnNngIepRtDrWkP9BqeJN2n0S7Jv8dLU24/bqeO5m7J/R26J75mk34jHvtbA3ZsZJjTfZm3IfpZQsDO5gWBJJd/39IWQHLiiTei7Jea9CzxptkVod3nwDSQ+kbwycIzUcv6IHs/ZLuPyYgReTk5ZTaUaHIG5BCRCEGoISk4vALtuzjr8rBbAexu0flRolhlg90noy+qY0isP8yw6cEHwQjXesckraGySSW0N08ZYVkRN4IlCrddm8XIB/krmwce/fVxjPKNU7Cs6bzGBG9+PcV9pS9i06SvTWXrwKKxLc9dqyrEJrM6V1BeMg5Zb3eXh/VpD62JVQw+/GYjWsAkBLRe3zeLzEwYuCQPnEA0FkDMXLP+wvWvrPJJbY6w
 3eMAwGOj
 ryXNxEhNB95XfnOKWzvQhQ1ZX2+iL4GEVAM4m0jk73ldBiiZ3vt83cajtPcDScektKr6rvoLCN7LMfZQFeHz6WjQThJxNx2YDNX4VgHMQs2QQ+xRcYCpXLZ4utKLbQ68nCT/D6tFs7glYyszCD6yLZfGeVYL5RYoDk9L10+F58hfVn8jJZIDMem5zVTQMf/gCVzmDgtFzEAP5UoRl47xkdn1AUbuOGSHpR42ckeI0+S3nNbK12yLZQD2aWC5QJyt9gWqPodBbbbRyHVa40HIkfsHZKy9xku5b+UjSDJPQgk+6KgGlBqg/qC/trvQZJ23yH5cq1pccCA6yf1djbpuRJ/Idazl/RbpQ/DSI/ornM+p5g2PJroqCeLAhIGbVWfr+/UtLoadk/YUxDVUjugki2IYEHOoGFurh/vRyoU3rEW1SywJg1yxvBlXjYye6X2XBnoQ4STglFMcA+V3OH/DBFpcQ/REN5iBaksUQMPtyIeEzbdqNoFbP6Er+UBerBYeaFiC5+MNpZalrCBQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 13:16:27 +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> Files created in a casefold tmpfs directory inherit the
> directory-only FS_CASEFOLD_FL flag, which shmem_set_inode_flags()
> then rejects with -ENOTDIR on non-directories: the inode records a
> phantom F flag, so the value FS_IOC_GETFLAGS reports can never be
> written back and attribute changes via chattr fail, dropping
> NOATIME/NODUMP from the same request.  The casefold mount option
> constraints that commit 5cd9aecbc72c ("tmpfs: Add flag
> FS_CASEFOLD_FL support for tmpfs dirs") landed with are also
> undocumented.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/2] shmem: do not inherit FS_CASEFOLD_FL onto non-directories
      https://git.kernel.org/vfs/vfs/c/2532f393a4ae
[2/2] Documentation: tmpfs: document casefold option constraints
      https://git.kernel.org/vfs/vfs/c/275acb3e342c


