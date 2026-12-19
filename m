Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C5B6606A334
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iX6Cklw2
Received: by kanga.kvack.org (Postfix)
	id 0FDE66B05DD; Sat, 19 Dec 2026 08:16:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D5C06B05F4; Sat, 19 Dec 2026 08:16:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 013626B05F6; Sat, 19 Dec 2026 08:16:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D89016B05DD
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:16:38 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 527E0140D1E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:16:38 +0000 (UTC)
X-FDA: 85560782076.26.B57E25A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 86DBD20006
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:16:36 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iX6Cklw2;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797686196;
	b=sDwGosSF99fUV8Z3vFdhJrFiVXGl1h55NSQ3nS2C/WJWOt4mAyc/Po1EzliucBkUO60Ow8
	h2TZf2nxSamB//xX7HUx0S2xnohhNK9xJMVdOTaS0Aux3lsSb98W4FpiQ4IvBAHkjJyaY4
	QR+Hmu6jxgHRBuxD+EPM9p/I9wpAexE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797686196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4bACTNP/dyjHsGAbMXDnpTq7VYMnnKrKZcF8NGS089U=;
	b=GUAPIT0+PCgGyiUO7OLR0HLSiWcZHXgq/Fj0wNfzh1pvVVa9QIOffqkK1bHkFb944G5AGe
	pN3liFNzPVYCXY3FHB6rjC5ulaGSGkpTZ8DV0b2lTEnn9lLBRFk6gp16WPeHuFLViZ9qfV
	DTOWGLN30MGcJswwryDzPGx4eZbAFjU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iX6Cklw2;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABBDF43650;
	Sat, 19 Dec 2026 13:16:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7291F000D9;
	Sat, 19 Dec 2026 13:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686195;
	bh=4bACTNP/dyjHsGAbMXDnpTq7VYMnnKrKZcF8NGS089U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iX6Cklw27Ioa8Py8L9VsC/8fQ+cfj6o8Dfm0Z54JAZ+cFqMbcj/3i0V5oPue2o57A
	 pPKx92+Uxnn4Kg8eFVxrA+UFFGyquFzWBqjg8M9+iKVLj064nflTZfbSc2FpJCMIVF
	 dsRDxIb5tjgXV7DkgfQCXm38suh8kRFmwlFvJ9rCP07OA3FfvRibFxsIV02RJUtz/h
	 nvU2iDkgiUooxXv01xUVYxmTLNEdHn/MuTLtPccPGOKHhAMXKBP7e2CeoE1bmVQef3
	 e4ZZZ3sBKKoJHbfQ+DwRPNpKUqCzTUYVzX6ynbdHfu3AZXCJGCJVD1q0MltWe94yvc
	 PIVb/kho7BDwg==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Jeff Layton <jlayton@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	David Hildenbrand <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-unionfs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	Jens Axboe <axboe@kernel.dk>,
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
Date: Sat, 19 Dec 2026 14:16:24 +0100
Message-ID: <20261219-kopfhaar-unstimmigkeiten-etikettieren-485bac9c8362@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org> <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=934; i=brauner@kernel.org; h=from:subject:message-id; bh=XSuEBZxPpIrmk8w79oaHJReiePVa3cm1HuTSKAhZVjA=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoOq7CLvA7yhzvhQv214EI3ruYdzowXP0dfdC KZl7VmZzy6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaDqgAKCRCOsFbVPuyx LQOID/9XiL+q90ReXXYemZdxEm7lCguHQweOfiTCSSzvs52PWCKGpmEL3W2VjhR+YfnyKhU97vn 6uvpsJXsVgzuy3oth2JIJdCeLIx1sBUPVMEBoqoy0/Ra8Pbqcn98WmMoW3XIv2ERc7qCUI1jzLk vhxag1NfBc02YoIT1YMQ883jbcVjA2r7nIT6pq+JawCQZ/+bt3G8w6drpWzZ0UNal0PC+UaPslV HCSVe+AIfiLMWAo/dbMi7nxRyqVvaFi6a3AsuF9ONai9kjtN4ESOANk+244cNa/DzACZdQ+I5LT PFMClASq3KOzDjX0vgm41cBC1EICZkL4G11LO3k4TgOaddqZeM0uxa2ywrevKSt7+iDXDm/ir0B SMkLq+gVAqkVksI428bbH9E6tKNHc6za0/42xQo5PXgaa6CkY0EED7hnAjkbty/kFZgivW8J8mf bHc/HOsEknyI4w4X3rUk7Mz81dy3/j3gR30MtBIRko4HemyHfQAmIFbwLwKfrBIV8tunoUghZzG n1G1GaYFFcSNA0oOFOMyDeFdyPj1gTJDlvHXkfn9nZTRL4eNhYioufgsUm6KCELp0KAPSHWjbsl jr4BkG3VV1vHb++bent+9fK6T3OV8lCNJuDkbwwrKpZBt7n4dJJyZNC7Za2DWGmlIJkk5yEJ28h 8LO
 9dDlspZi
 uu8g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 86DBD20006
X-Rspamd-Server: rspam03
X-Stat-Signature: rjo1yzpno1om7wtr8d7ikfwtq66jw17w
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797686196-281331
X-HE-Meta: U2FsdGVkX18vfD0TNJS/+60Ylb7GdyplI1f26UZI5Gu0/LbLHjU23/XHF1GRz8efOW8zYE4YVGhFjDtMpOTNSusLLT81ApsV9uQ95DsKanb/SYxe+9HfKgwSmd9/c3xlSQ7oxI7eaLA60mUHMVpJ4XpTQkLUod63tW9QsfbockZwckVzlXpOf1yzsi1zEbB7DFlnNNS4NpqTm1Zw423izHnztgSZSoH5ircEbW7HqK4/FzlEkk+TD+/3Tvz2szNlTXJ+yvcT2KDJ7nCpJqo3PWNXiDltnBQx1lFE1I4T1YALADipqxixLAL6BDyhpzaGQ4CJxgXyuVVVNU4Uedb760t1957ULzLvZ4fNQ2w5OnKTCyQE+s5aPn8q5Lf2g4vrKKkuPee2CqcRfhsX/dp58xhkAZhmo6oFjJhcCi4FXWNDBW/UFQjWSbU/ZPaXdwpWjL3gvvKGlAD861dGpHJeAj47Fm6uVRNat+hSja0fE7IMzuSFCRgrEcDtNCAf5USIqZKU6K0jLf32Bz+wBrgoxYcN7WQXTfuONYsOw5RQCWuPAMjsUs6zAzDMcarv8V/giaGgvinmsLnngRBHvKAPK9S3vAFnCgp27n5xOHhNHRxLFl5/1ECmhtQ8wwWbyx4Q6psMBEprgC2TcMaxF5UtHxlIH/ivkdKcMeo1gGJ8rU25iItBMvqHVnjsttuYSU1hp9/cLp//zbTTJHttQIjIKk4XpZVdePqrO5WKK+48WHC6YkH/SzP9lYAgtBs/g6OxHbsawcxPmAJWtEe3+vcJnwKr/dLgVG1MdjOjQjIxqwllcBY2IwcY6lVwEcyP8e0TXb/eQ/aVvly+hijqxXTUEhG+NCp8n3Wyw75guEF3HMguyaPd6JnjT9jbCMRkfquhXY4Zy9zFa1qvaBiy3jLzCj9Kc4Et50fcoIP0CNLtx7d5AJAm/elz+LnoQMg7axuyBfPJHT4cawYZJ2ouKeJ
 f+6Lp8C2
 f1z4J8KfwVbPwLWfbQTWV0aJ8EH+JBKQQFGcsngOhmBihHy21Vc063Xous2mRA9jUKCEGyaq42wxd8zaLwhbjdscgyYnmqPTBp4u9d/C9jOR5B/m1uHKJWAiYB6b3SEGVGRQ1qNTIb6lc0UwgzXDwgLlZoHgQ58oaJPOz2RueUXAXGCucN8hmwXfvMYVO+H1cWeaSlDo1cHnJQytY+iCySVzDrnWqjJq1P/C99jm9HNMbGMFCfg6Mj7Ty8g+RPvFk/hQdAPlEAsLNAFQ5+g2grlrdhY45Om1jNcpRxoiaPUC6IMDTqWJ8hs5Ph1Kk9F0Lv07yWNYgMhoUyHVD7AGYnpITZuyIdkjZRXYZfrs6y4wPlFYru9NNKpNmSfzuhr0Bg8j+RBOAxew5mj8BjTOJoYcmjtMuCiCxeW6yk0rodquUUNZ9rIcU//HZ4bA7oSzYoJQ5YSm0ZACyZ030WOHZbCD1ab9DupNDr21uvyGR7+0vVh0oo/LdKoNfz6Viqzg1O8fwQ3rSaUWEx9o5tq6E2GjyYA7bOSjxpjIota3fhcUWvxqM6eX1p+a5BGC5ehh4IjLxh/UqJLgQC/LSY6bAcP0zMtXEWVeY0Q4SoVSsr8aWVM838PkG3xLwqgPlKOoAWTGuivws7IksG4ZCmU2ByLfDKzhXbu2s5LrVFjxLsh8RVIe5MKA7foe1X3sVLLXKfu9t2/U6CUxKj+UdBwsmlo9uzQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 01:12:04PM -0800, Linus Torvalds wrote:
> On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
> >
> > +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;
>
> This reads really oddly to me.
>
> If you need to read the pipe head once, then read the pipe tail too,
> and use the
>
>         union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
>
> pattern and get that head and tail atomically like they are designed to be.

Agreed. The READ_ONCE() is only needed until 68/83 where the watch queue starts
posting with the pipe locked and then both are plain reads. But I'll use the
head_tail read here in the meantime.

I sent out all the replies I collected to all the other reviews in one go.
So there's a bit of mail unfortunately.

I also reported some odd memcg behavior. That whole codepath is wildy expensive
on big machines.

