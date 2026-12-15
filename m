Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F37E1606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDwQ3jur
Received: by kanga.kvack.org (Postfix)
	id 0F4996B05C9; Tue, 15 Dec 2026 16:00:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A50D6B05CA; Tue, 15 Dec 2026 16:00:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFCF56B05CB; Tue, 15 Dec 2026 16:00:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CA68F6B05C9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:00:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DFBE512080B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:00:23 +0000 (UTC)
X-FDA: 85547435526.28.A0168E0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 452771C001A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:00:22 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VDwQ3jur;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797368422;
	b=lZLR/V/EitwAS4Jv40ti2JOfs5oQHJuFABOBa1TisALa9ctFWXq3OX4QexOtlEYh/OOq3v
	BqF9qebDSRDU96zsh7GQr8n7k+FNGsn1LJRaKsO2G419M3xsWzmxLIhpkK19BoYRgxgqdY
	EDuoGPlLYQKAlxtbw5z7MXZR+SllkrQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797368422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qBU2fPRCZBNpLdscHhLGiCkG0sAfm712eOi0D+rfOys=;
	b=72M/WX8vmN0p6aFP4D1wldz/CzDqWaABPzgbiY+iyfJpMmTxwMivrhV5YRB1NPzkS+caF+
	scra1rlUROZskD1QoJI6g1k3HKv9hhd1vRvspECyfHPefvzmvXiuyQya0HGKSeL2C7UYDZ
	fJDBdWko5F52pCtwRZyFVaYjnZWlMe4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VDwQ3jur;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BA3B56140F;
	Tue, 15 Dec 2026 21:00:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4567E1F00936;
	Tue, 15 Dec 2026 21:00:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797368421;
	bh=qBU2fPRCZBNpLdscHhLGiCkG0sAfm712eOi0D+rfOys=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VDwQ3jur6MglFlVtEVeM+EESIoMK9q6fsvJKyH2TeFm6R6lgxTHqUYAhP53SZ6hU2
	 fMyFFdxnDlROZWwnh9cp/guWvaRmBUXaPacxY1c9POFeFLClMe1gH9hWZ4qTstZAbV
	 LrADT1YCpPqhDI9obkO0gIJE4FMVqgzQeUavcPd4I9mX7ni3a/ruJSj6aCzVsLHpRy
	 Dt80S9Z6s8Bo7qNJr7IsNxkUCoL/TiECZBnr7GuZXkM0e5yHZ5e2flKNgi0q7CB4V1
	 Z7iQAyS4s6FNjZLTVBTbbk+q+AE7/SJI82zuJCjvc3r43Ahzzu6qYRReO63Bol3mKW
	 5Ty5Q+aSCJxbQ==
Date: Tue, 15 Dec 2026 11:00:20 -1000
Message-ID: <bcb41c6ed167abb79711c74afb507887@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
In-Reply-To: <20261215141252.22749-1-zhujia.zj@bytedance.com>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com> <20261215141252.22749-1-zhujia.zj@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Stat-Signature: qefmgry19pf36hebuqhewsby5oq96kq4
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 452771C001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797368422-444296
X-HE-Meta: U2FsdGVkX18yXGdK+cFfB9Sp4Ku82jTZ5dICe/P5Oto7+qOyh3r7C5Roc/0TJdUsBl7e/5tWjG6qm5lphHye/JCuFYhtatvmZ8Z9Gh/Eue4rJ/IIOlqADuy+yWzkjfs7STWE9rBtIzrcdYxMjrBFC+8RW68YbEDb3Xz7uvgjqyFI4VMSmw0uxlNh3x94NR3DcOzpmTSGdLqPheg46w/AsWBjU1elZmUFCSpv8qyrimmOlIqx5HDkaY9LMiGUw5J6AmFL2hUigxof/wJEinaDvgsCyWlYC60HWiNtaBKj6tsoQjDb/70CO2/er1UtY6J50LHkYUASi5aLExK4TnUCKLV7hNB6aD69wha94m+CwkC0HyMJdj1KOs2tr8TgKfqPmOhNJae2rQTGYCttUuSK0jQxIlMQM5vyrloky7jZGgIDFWKXDSGbZOmdphdMU19kPS+1ImEWWbSucdnti9Bsn+V2U8UpSLQk07FNlZV34ek4V2WNyebMjEkiGK3VDP099nboT39xZi/tzu+6+soC+ENF2K95R6F+Gb4mQED/wwZ9sWDZfSEL0uckjzNrU0g5YPTDBaplfd9zeT7fogOCDxOtoNzod2QUMroprha3lPmXyYyTxOrfwgJw4zp9wCCak3/qPtFdbokQUz8n+QRWAR/hk730lCGIxr3v8M5jTLMq4NnWKwYqtG4iZtkRPaBoUfrtT0BMNG5h9p0YOqwqRWey5pC2ei/5rHOBo3Hza9cPp/eCYmRcN/aozSp++hZWFkQVO0LweW+IYIdX6qjS4zKTe3ZBwidSn1Q/7hmI/hPBY7Alrx2t5kzUEjYEfFczTW7f5PDD2rScKH+IYrHFKugsQR4DmEuMHEZ/2N7aZ41TzyXB4yN6qHiDMehK/+tRLzYgBDriyS71kvP6kydKUAUoo3A+8bSfAZgNz9t4rUK6Ul3I8dwlh7Zr9abXtbIYdpy5WzZWKLvpveJ9qkx
 NYpV7y5c
 KQNyhd5q5JtWWg2cywebtCf2R425398pPhB2KjY8Gaw7aPRsrhSGvV2aTMeq8R6mq4dt4yKBMwmf+6NI5GwOEIfYjl7DqYIFhQY0+8Sn5xnfmp8ei5QJuRu0lsZvT9p2VHRlyLv7k/RBh65tP+PpqHqJp4Df+7jPLCaEoDRnPqRLd3dEV0jrOXylSfpbY0/a0YfHPWp3u/7lA/PiDTLv6UPexKbm/OXKDLFOTk+hrR8hjGi0D2YfhucSbDiv7DZ2f3YaAAfvLW8kBIXmsCkIkJqKDywquHugEWU91OyVL8aEwlNQbYDArsLnYn7FlrLTHPcwCuhhQ1HDw6dcIJZa0WFT295DuW4+LCR54M59heWN76Nyq4lG4NYkGA1PM2B5seNl0+vftLrwHJ9/jrkP3Iws5y2iH1hstzWjAQ890ZKEQrrTaNMJ+v1D0Lf10jqMby98cdWgBXFN6yGLxM5iitaY3PQrZD4zpjLwnMR8NV2dEkSVS+MiduG2PkwcSLQkzXwzK9LDhAwqIuAKF+rj6IolFbLLYUFaTA8aJO97TNJDe7txZTJy7UYeU5l29YtO0wg8z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:12:52PM +0800, Jia Zhu wrote:
> process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
> entire isw batch, keeping it held across mid-loop cond_resched() and any
> preemption between unlocking the wb list_locks and up_read().
>
> On busy storage/container colocation and short-lived container hosts, a
> batch of up to 126 inodes with many dirty folios can be rescheduled or
> preempted repeatedly while scanning i_pages. The accumulated runqueue
> delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
> warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
> subsequent switch workers, and cgroup_writeback_umount().
>
> When need_resched() is set with inodes remaining, break out of the loop,
> drop both list_locks and wb_switch_rwsem under preempt_disable(), and
> cond_resched() before reacquiring the locks for the remaining inodes.
>
> 4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):
>
>                                         Before           After
>   sched_switch holding read lock            51               0
>   wb_switch_rwsem hold p99/max   4.7 / 11.4 ms    0.5 / 0.8 ms
>   sync_inodes_sb() wait p99/max   3.5 / 8.7 ms     11 / 181 us
>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

Acked-by: Tejun Heo <tj@kernel.org>

Thanks.

--
tejun

