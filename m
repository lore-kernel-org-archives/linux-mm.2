Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77B94606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 12:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=A8vxh6vv
Received: by kanga.kvack.org (Postfix)
	id 691836B00EF; Wed, 23 Dec 2026 07:55:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6696F6B05B0; Wed, 23 Dec 2026 07:55:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5578D6B05B2; Wed, 23 Dec 2026 07:55:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 36B956B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:55:47 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6C4EFA940C
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:55:46 +0000 (UTC)
X-FDA: 85575244692.26.D6C9D7F
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7C94BC001A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:55:44 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=hammerspace.com header.s=google header.b=A8vxh6vv;
	spf=pass (imf28.hostedemail.com: domain of ben.coddington@hammerspace.com designates 209.85.222.181 as permitted sender) smtp.mailfrom=ben.coddington@hammerspace.com;
	dmarc=pass (policy=quarantine) header.from=hammerspace.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798030544;
	b=p+OVHNycx4BLY/li8Sro5u6+SGF//oke0y2qGmbZEndyJo1Y+cjEyiN4tZsY3f/vAOP+P0
	OL8J9xOd1WkUpStsVRw7WoVVCT9rt+klI+ycD0+3P7uiO82++4AxFQE7zhHE9SNWPcjBzP
	CwOMPw78xI5qbQIHSlWSY8dwSTEBHEs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798030544;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
	b=knzT9OfS3TN3Nqbd8UI3+ZG9vnYGCevpkLnByqw2roFTLh3N92mVi1ymiVzZz5UcR5RHe4
	aKBelect3FvZWjDQeyOdhetbq7zxUDeVPpd9VqoBwYFkIHj2wycTqThERQONLqjDHs6i1S
	HMGKfU2wDJpP5BZ2p7EgWNaEyBL/8vM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=hammerspace.com header.s=google header.b=A8vxh6vv;
	spf=pass (imf28.hostedemail.com: domain of ben.coddington@hammerspace.com designates 209.85.222.181 as permitted sender) smtp.mailfrom=ben.coddington@hammerspace.com;
	dmarc=pass (policy=quarantine) header.from=hammerspace.com
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c91e29ebaso211023585a.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1798030543; x=1798635343; darn=kvack.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
        b=A8vxh6vvEKCeeqwEYdhpKRC+JR3yAi+zJ8j2sq5UZMxc5WGzyd+jQ1s/5RtcG9aNKk
         MnUVsi3hhDiKwVHQJupXStwG+KMrH31g6c0bI4B/iSEMjn3gWTbHTr9APu/TmZC2Ze37
         47CPsuhm+GioRK+YKykfg33r7wX3P/42POO/a4AL457TwIe7LiLkFBP8DIonNpwBEm+w
         Nu+ufk2Ujp6NSmAQMs6IZAAb9ijiiUIu0uI/5lDsaRwiudlmEgRkhcroR8BaIsx3LmkK
         fPkZ6daCtHE5WnRW3TiRR+6es6QNlqXTYqxFIaDIBWYDOB/1tngLD/e/xwXI64YPw1rb
         0rnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030543; x=1798635343;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X1OrJVnmFsK/82ckyq9MiBRoO+vbs0u9TrD/ZtGo4R0=;
        b=ZvHIVR1J7hvDn3b5ftVoSe/yhEzQCriTZAhoCjF5hjXzJ0D3TnAznrzg7sXCkncdU0
         5s4/Slrp5dzSH9Yt/Ox95bT+90GIlrNAkUVTK6oz62scI3MbU+bFRophw8XO+6AMDV2q
         gB2UctPqZe4w7MlEpr0Dc0IQqEVaay6743y4nSpS4rC5iBKF2SQhPg85LMW4EXLbVgld
         OVqjFC5cFgvWIGCPeZYIIRm2oQaZDp8J1THw4Tj/xAl6C0PbjhQGxoFD0OlINO098/CX
         EzPQ2FHgLZT+NlyMv7Di9Zn9h9EYvoggMp2JxY4nx2ilewqW0xiFZDl9QHzwevcGU8rE
         HXCA==
X-Forwarded-Encrypted: i=1; AL+hErEoitJCgHA89C3Jt9m7zlidd84tHyKVDKgh2JldAGJI6cDYWfFfyaYMkyN/7t7ybOFPRD2mxv/tiQ==@kvack.org
X-Gm-Message-State: AB4q+uHj35GnXm0xwDeUi/M42mXHSn/rW24i6g/u5CuD6rQMO+xUAVMy
	31akcTiryV7bbdrhYksVlyKznI9aKhS1lt+rmGZhmb8a4TnxV795kHTPcPsrd9HD/Hs=
X-Gm-Gg: AZFdTZdJGJCD2iWhAqNOjSRz8LrGZu3LtcYtShmETrRNd4EoxatACzw/5nczTAp9Gpk
	c3P4dYWvydlYbKCppJDcvTJd4m9Q9FOtD/bRWgFnxt328utPG6mwQd1ry4GuTIaKUjvH1aEI8IY
	/ynTfOPirNdhOKzehzfkvNE3YxcN83wbN4HzU9YCqiwlwO8HpMMafS8v71Le08vhJAeIKIqUcLA
	8lZWLh5zdWiDt529zfwmSbe5dtmwyiEZ85KmGpbi9Y88gR/lmn4gnxo5CaUqvv+XGPWAaEGjE6A
	axtpMkNSZ6MV8ARfYPEEe23x+BaWa6vQe5/saNDRGG1GOcIlf3HkUdbEic4/y7ShMYj15HCEf7X
	f427N4qLV34cEhO01HIO1DConrR24ALBOBcRkMS0LstZkiI9c4EbGWtOQ1QQJlpLsnFHx70aEZp
	YtzkDBMeearEn1DV+qB+jQhIBLbC9tSJL6kDPWwR1ZhKiBfDv7eDcWMyRhB1cuVQjdvUzqNaZS5
	+riVyhj/JHhmPyLrCdmwLmJyPcoawF0wOImxsVxjTY+Gkb85tTpq9lYSUsj2uc+RMQapotvHZpw
	RoaUH1sn/saymrDwalzF4IpEOhgrFcTyJapkU0XLEPgP44nEC4YRotu2ZU1ULmJc6AU=
X-Received: by 2002:a05:620a:7301:20b0:94a:57df:83bb with SMTP id af79cd13be357-9562926480amr677095085a.12.1798030543353;
        Wed, 23 Dec 2026 04:55:43 -0800 (PST)
Received: from [192.168.37.1] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95409e1bb06sm728932785a.36.2026.12.23.04.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:55:43 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Mike Snitzer <snitzer@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, linux-mm@kvack.org,
 Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
 Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
 linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Date: Wed, 23 Dec 2026 07:55:41 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <41D6A2D4-26C6-4DD1-8A5C-5974BD17E975@hammerspace.com>
In-Reply-To: <20261222070233.GA7845@lst.de>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <aybV-VcjXdxKfNNf@kernel.org> <20261222070233.GA7845@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7C94BC001A
X-Stat-Signature: y73ptiz5dh8euwpo8ut4cbo6bp43outu
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798030544-304989
X-HE-Meta: U2FsdGVkX1+LKR9Od/hyiJGGE155Pal3g9TijbxxilhY1pQ2uMVPaI6pVUNlcMBo+P1o20qLjVqFVjUuoKhXkMFUtzrAKqk9pVJDluYVsw3NB3HRznU9H+m34vl//6ArkNwzsRk9rwk5x9LPrlUTZEQfSgCHz6ze605pDbjBEZaXyvPo8ykMsYv6Rq2Fh+SYSBo+oRDabvK3VtQ/VRALPQ4vYdF6nsL00aIVTwCu4/ue29axloB7aGctKkuN0zDWjDyFsci+ahCcjnPU54fJd1QJYszni/xowVddmyDP3v1olTWO7CKIGLLMu4fVvKbFT/mjAEwHAXl1yKaexnmxlJL1Jz73CLwgkBi+kh3GXxslWkza2waBT0OV84ggzYGGC/tM1gS+RaYcU+WpEGW+ak0fXdHPkahwhoPHlbNsioHYA757N0Qjtb9Xvem1/iE+JXCVdpGLathYpJAPC7tExQFMsrv7WwTU+r4I2LzcYbJzXVpbpxtiX6k0cKTArTBdaIHxyuC5127OIDxvz/9Vd6n0cs5j0sB75JBYGBzjIaSJkNGnVTQeg6LjB5liSDV+SWIL4CJeNXrjeG35gREHvO9JTZTgf7qXzKW07B79EEFpmztzBqzkT1KAgTxi4PDDnO0tEP7oGuEtL+Jjw/7rtep6UuA/1Bh8NpSGoBzH132P4QgC6sjKTw9kP+xAKA/sgoeJPByWZTFjG8um/+Kws0iUtnTBVVwrjCteldAs+vnUtNwsJ+RqHoeFnvcVyGWXnTjpCFh0gSrl+TAoO6+IvzEuby3TU++FcRofKSnvLIz9M2dVolpWk1ZkM6BLuisTt/8THTZHYpk+9pBUpRcZQmg+ywBgYPEsqeRhgZGeNj/KFsldg1rVgNEhpbTVau33GIa2uhEaI+ibJoTpr6yjHgJZDg/7hs29ka9b/F/aKy3C0WT8ucJ92i2vBXKDB69+toacrb/S4gFdg7hgH0T
 g5qIakTE
 nWXjrK/4h0UoIPGZzyS//mYSSCcXskyzMvfX8/W1SqonT96zzicmC4Swq9BO9WhlLImjNM2UDjgr+iFyfUvMn5zoZhS0OIpa3q3xf1L1zv/Gknd9XRLJioFjS+eAHmpt2bxveyk5gm8S32PntEoRrnXMKrgjTZXZkc+c7uuXzdhm09Y2HR3YpaRHodCiry1DbA0kYub2NUCqu0fClNppknyrXsbUACSDzcmFIhS4wJA/+40EKb5EFDE46Jgucjx4q03X3x8NncmZkffiCx+VlQyhpNOEz/oLWvYFZFNS/Ku0E12QgdeS7TpWfYw+7QUv3IiU6t56V0ieG1/pmfjo0eshq/0G+yInEjqsJB4bOJ7EiA+Rt4CrylfFBc1mMlAOJTGyziuyWgbBIzOVk9BNTIxVFNg4nFgsY+QSgKzfN6SCINF6yeo3SXr6UjL/LOzakcj2gf4kdsffAOxHA7FXGV/3YPcd4RwRliZshIQEVj2Pw4vxP+FYALysWiLtdPqnvyQx5QZl85p2jR8mNufFy1bPKjtLlv2H74zJh7AvJyEZZEvE2/N1slqNpTNNNSvotMhjcYVaT5XdFl9GJjeGCUHr+XU8JU/nTEh1jxXF0Ul8bkF5Xw65LZwtn2IcF/DRp3jdeznvJO52Ie0Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22 Dec 2026, at 2:02, Christoph Hellwig wrote:

> On Sat, Dec 19, 2026 at 02:07:37PM -0500, Mike Snitzer wrote:
>> Can a maintainer please pick these fixes up for the 7.5 merge?
>
> Only 1 and 2 qualify as fixes, the rest is still as controversial
> as ever.

1 and 2 are fixes for released kernels. 88d6f128d06d went into v7.2, so
2/5 could use a Cc: stable # 7.2+. I've read through 2/5 and the locking
looks right to me.

3/5 reports the counter that 2/5 repairs, in debugfs. Jan and Jeff have
reviewed it. What is the objection to that one?

4/5 and 5/5 clean up after a commit in nfsd-next. 3f35598ccbe1 makes
NFSD sync a split stable WRITE once at the end, where v7.4 syncs after
every segment. The buffered segments lose IOCB_DSYNC, so
generic_write_sync() now wakes the flusher for each one, right before
NFSD syncs the same range. The shared page handling from v13 isn't
needed to hit this, and it isn't in this posting. You thought setting
dropbehind without starting writeback could be interesting last year:

https://lore.kernel.org/r/aG9zIQTuMqmfauVE@infradead.org

If the concern is a core flag with one user, is there another way you'd
like NFSD to do this?

Mike, you might add that to the 5/5 changelog, with the kick counts and
throughput on nfsd-next.. I think 4 and 5 should probably go through Chuck
with an ack from Christian on 4/5.

Ben

