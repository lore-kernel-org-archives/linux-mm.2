Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71FFC606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 02:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6RAyg4X
Received: by kanga.kvack.org (Postfix)
	id 20F676B05B1; Mon, 30 Nov 2026 21:19:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E6826B05B5; Mon, 30 Nov 2026 21:19:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FF7F6B05B8; Mon, 30 Nov 2026 21:19:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0549E6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:19:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BE3E01C4648
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:19:22 +0000 (UTC)
X-FDA: 85493807364.08.64E6420
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2DE0D20004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:19:21 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f6RAyg4X;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796091561;
	b=hd97Iq1C6LEba/8IU2PQiUkXQZI7vW5kaeQgn915x3SeIIFctxXJy9QIObZ5UHTGXHzRSj
	YThk0FF1zv43afLTYniYatA+g9ngiZpbl5jNMsGTha3ENoExGXneLfYRlrGkkPQlQRv1+i
	n0KBmr1gr3uFqhHR5iIYP8tUsUN6gQQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796091561;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VOcmYb5roBu+uB1TTrsdgUGDKaNTBnZtnEryvC7QG4A=;
	b=N6thIx8imPLeD2kGB69z6ofhyN7rElIyX0O0C3o6X3yBYtI/QUYvNsFnw3FFAlJkKYy0oJ
	z3K8tFImoITjNHBkXeq/+ct7jqrBUHWEAQrkNpYXVax/21wtTn76m/IiOa8mlPnYq+GoLP
	yXZ2KDZXzCV0CVTGIPrqovN+365DuLY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f6RAyg4X;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A559D4428A;
	Tue,  1 Dec 2026 02:19:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36AF51F00897;
	Tue,  1 Dec 2026 02:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796091559;
	bh=VOcmYb5roBu+uB1TTrsdgUGDKaNTBnZtnEryvC7QG4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f6RAyg4X5HftQ9WXgL8Kj3GtVluZVYz0Jx33aGi+KlRn39Eg8nKSn5y1M22weGPeS
	 +MaRB+7v7n6XOmfJwvmMTU09ZKXxiGyhEU18xRjKf3Foi4RibArRHXmIPXIDfaNeCn
	 qWyORj6QtiEyIxrb3VMsfyIUKp6VQR5N132CUPSQ2uMmxw8nHs+23aX/azl53El2XX
	 4vuJBL3jcpwLSMvHlCeRL1GKPnmZh1bemLOIPWGVlBmLZdqjqdmDoBm6sXw/xNhQyN
	 emJMWTpcfY9nFfDfhAQawe5rK4QHpNG2FsM8VnR2SSGKoJIBXXgB7f6ryhDn/34Pee
	 Lxd3BxJYzonNA==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	damon@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-mm@kvack.org,
	arijit.desaii@crusoe.ai
Subject: Re: [RFC PATCH 0/4] mm/damon/reclaim: enable auto-tuning features by default
Date: Mon, 30 Nov 2026 18:19:06 -0800
Message-ID: <20261201021907.121998-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261121015324.83753-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 2DE0D20004
X-Rspam-User:
X-Stat-Signature: inpyahb9gjukpj75ezga1fbepjmtxamm
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796091561-143342
X-HE-Meta: U2FsdGVkX1/mPZLI3tPvRZmtvFnDe0oYIoJ1dDqT5k1GBI+8bNv9iJpmzy8Wi0Tp9Yfmw4JiFxikuJDNnYKgAumg4xgAx2K3Mi7LtU3FrwTHDKzMH+35aPV/kziEYtfDq8HaNRud2yK4KkLJtzHjaogPrJMP8QYitMJAKZzutaP+kOljr5FmwqTf8//ypWKx097rz/SS1zIpAUB45zkYIl2ROM/PIW9WleDIVTznFTFUUFSFIEa/oTsjfXKWQ57RzwwNLJ1LfPr59oDlfi26wPBQ4f55xogNt8s35b3Er8dUn4TDrGxPp8ZuS5FeRZ9pdKPtNcGKLw7fZcuzp+XZPlcPEGCzAQHc1DUVgqNl1bIA/7TcUMo/8iwQV76sEYbSo7naZ5POKCoyqxy6ETvU3cMbd5CqCqXJPCUlmdVjzC2YpbnWUP6NdzyLVWURoqobi0AjOVWbB8ImeCU8+RjAiWOC/TklyiPJMF+k/koN4XRpxBT2i2Cr5gIURulwZM1NzpEM1HSZ25yqXlJcxIn45pOOFvPjtsAHzFRHiegQcDIhLjZVDNotf6b/h87dvXUZNxsZb5VeBUFQRxIPNmweGcmyOB70Q/FciWgxTemmzvVcZWxmQ5hxr8U2u1KKWjpNvH15ec2ELCNeU+et927xRvkk69/QQSqsDSMPgNTS94U6kozdsYQSsOOW/7xDScD+DJ/8XGOeaZgrHFbCuGICtHjKF9u++8Tf8MLFWvVOiK2c9Jg/blYq5c9RwcdU/6Vh4pEKm99tmVNnFRcwGZp7BHg3FJc5+yxU6v5XU8pjXXmhM7gMp0o6r51f8sbEdRR7HosOxwujwHJeVx/XZarQsAbA/AIcc1nyUdXNbzfYW+SjJZbLrAaSLUPI4PZ/24/1fcto9FDfo5wYLBX16256JXNodVmqsuxXVGOP3UVBwLCC6Eq6aqoAAzHckMk3saPk5WJ1mlB7C78DrP0dreq
 MM0KwYVF
 JILIbN2eHt1iC2875poATXrJRN9tSh3zvBllCD5KZ864La9UnFsvTvNSimrl73g9BomfM0ItrEuuguYwgF64zfj8jufJNpY0cyTip8BcBl2gXdl2KvEmSW3U/n8+rA2xjvY3drkgS/Yfsi2DjviIKirjAQGd7Wl7gcgFNCYn+ZPyN1nOfBo/ooA72zKKT0CGfuI9OKKF1I2Q5VdKe4NGwnANpJ1DbyUEechj3ED0DKSP4SzXRSlooB/mlvyyzDQVIvofyDUU3SVDORVZMVYiUiI2daLYggy16U9uVJVsIRKSfnOjnUfx0Dj+alal9Ua3EZpKHWPxjeHui2u4VgzCDK01RP0PfxQq3IJctBbKqfM6WdL6VgmpW1ZGsSROGhXafbgTugWmiNyI+4mABGFtt+8DDlgxu3pf3aDymcgU/LEQOA4Z7tLFYQ57jmgBE2ApD+r3q7xQ2XU+0tpEKP+nOGdK7yRdrHVUIbBikxBIILNPFJg4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 17:53:23 -0800 SJ Park <sj@kernel.org> wrote:

> On Thu, 19 Nov 2026 22:07:34 -0800 SJ Park <sj@kernel.org> wrote:
> 
> > The initial version of DAMON_RECLAIM was supposed to be used after
> > manual tuning of its parameters.  Among the parameters, the monitoring
> > intervals (sample_interval and aggr_interval) and the coldness threshold
> > (min_age) are particularly important to be optimally tuned.  The optimum
> > values for the parameters tend to be highly dependent on the workload
> > and the system.  Hence no small amount of tuning efforts are required to
> > each DAMON_RECLAIM use case.
> > 
> > To reduce the tuning efforts, we recently introduced two auto-tuning
> > features.  Intervals auto-tuning (autotune_monitoring_intervals)
> > automatically tunes monitoring intervals to provide practical and
> > efficient monitoring results.  PSI-driven quota auto-tuning
> > (quota_autotune_feedback) automatically tunes the coldness threshold.
> > 
> > Because the auto-tuning features were introduced after the initial
> > version, the features are disabled by default.  That is to keep the
> > default behaviors unchanged.  However, enabling the auto-tuning features
> > is only expected to provide more benefit to the users.  Disabling those
> > by default only makes the adoption of the features slow.  Also, it is
> > difficult to imagine real users who use DAMON_RECLAIM with its default
> > parameter values.
> > 
> > Enable the auto-tuning features by default.
> 
> My colleague, Arijit, found this is not a good idea.  He is now working on
> proving the theory and making a patch.

FWIW, Arijit confirmed [1] the theory and posted [2] the patch.

[1] https://lore.kernel.org/CAFb32_CXuUi=ntyNqKCS7ZPmqQbayLdHQuFNGgZs=VLxqSHskg@mail.gmail.com
[2] https://lore.kernel.org/20261130-damon-reclaim-age-ms-v1-1-595659163211@crusoe.ai


Thanks,
SJ

[...]

